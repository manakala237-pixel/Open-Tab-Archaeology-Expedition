;; tab-fossil-carbon-dating.clar
;; Determines age of tabs by obsolete web design patterns

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-invalid-input (err u103))
(define-constant err-unauthorized (err u104))

;; Fossil age classifications
(define-constant classification-fresh u0)
(define-constant classification-recent u1)
(define-constant classification-aged u2)
(define-constant classification-ancient u3)
(define-constant classification-prehistoric u4)

;; Pattern obsolescence scores
(define-constant pattern-flash u100)
(define-constant pattern-marquee u90)
(define-constant pattern-frames u85)
(define-constant pattern-comic-sans u70)
(define-constant pattern-web-rings u95)
(define-constant pattern-hit-counter u80)
(define-constant pattern-auto-play-music u75)
(define-constant pattern-table-layout u65)

;; Data variables
(define-data-var total-fossils uint u0)
(define-data-var total-excavations uint u0)
(define-data-var global-obsolescence-score uint u0)

;; Data maps
(define-map tab-fossils
  { fossil-id: uint }
  {
    owner: principal,
    url: (string-ascii 256),
    pattern: (string-ascii 64),
    timestamp: uint,
    obsolescence-score: uint,
    excavation-count: uint,
    last-analyzed: uint,
    classification: uint
  }
)

(define-map user-statistics
  { user: principal }
  {
    total-fossils-discovered: uint,
    total-excavations: uint,
    highest-obsolescence-score: uint,
    oldest-fossil-id: uint,
    total-analysis-time: uint
  }
)

(define-map pattern-registry
  { pattern-name: (string-ascii 64) }
  {
    obsolescence-score: uint,
    discovery-count: uint,
    first-discovered: uint
  }
)

;; Private functions
(define-private (calculate-age (timestamp uint))
  (let
    (
      (current-time stacks-block-height)
      (age (- current-time timestamp))
    )
    age
  )
)

(define-private (determine-classification (obsolescence-score uint) (age uint))
  (let
    (
      (combined-score (+ obsolescence-score (/ age u10)))
    )
    (if (< combined-score u50)
      classification-fresh
      (if (< combined-score u100)
        classification-recent
        (if (< combined-score u200)
          classification-aged
          (if (< combined-score u400)
            classification-ancient
            classification-prehistoric
          )
        )
      )
    )
  )
)

(define-private (get-pattern-score (pattern (string-ascii 64)))
  (if (is-eq pattern "flash-player-required")
    pattern-flash
    (if (is-eq pattern "marquee-text")
      pattern-marquee
      (if (is-eq pattern "frameset-detected")
        pattern-frames
        (if (is-eq pattern "comic-sans-font")
          pattern-comic-sans
          (if (is-eq pattern "web-ring-member")
            pattern-web-rings
            (if (is-eq pattern "visitor-counter")
              pattern-hit-counter
              (if (is-eq pattern "auto-play-music")
                pattern-auto-play-music
                (if (is-eq pattern "table-layout")
                  pattern-table-layout
                  u50
                )
              )
            )
          )
        )
      )
    )
  )
)

;; Public functions
(define-public (register-tab-fossil (url (string-ascii 256)) (pattern (string-ascii 64)))
  (let
    (
      (new-fossil-id (+ (var-get total-fossils) u1))
      (obsolescence-score (get-pattern-score pattern))
      (caller tx-sender)
      (current-time stacks-block-height)
    )
    (asserts! (> (len url) u0) err-invalid-input)
    (asserts! (> (len pattern) u0) err-invalid-input)
    
    (map-set tab-fossils
      { fossil-id: new-fossil-id }
      {
        owner: caller,
        url: url,
        pattern: pattern,
        timestamp: current-time,
        obsolescence-score: obsolescence-score,
        excavation-count: u1,
        last-analyzed: current-time,
        classification: (determine-classification obsolescence-score u0)
      }
    )
    
    (match (map-get? user-statistics { user: caller })
      user-stats
        (map-set user-statistics
          { user: caller }
          {
            total-fossils-discovered: (+ (get total-fossils-discovered user-stats) u1),
            total-excavations: (+ (get total-excavations user-stats) u1),
            highest-obsolescence-score: (if (> obsolescence-score (get highest-obsolescence-score user-stats))
              obsolescence-score
              (get highest-obsolescence-score user-stats)
            ),
            oldest-fossil-id: (get oldest-fossil-id user-stats),
            total-analysis-time: (get total-analysis-time user-stats)
          }
        )
      (map-set user-statistics
        { user: caller }
        {
          total-fossils-discovered: u1,
          total-excavations: u1,
          highest-obsolescence-score: obsolescence-score,
          oldest-fossil-id: new-fossil-id,
          total-analysis-time: u0
        }
      )
    )
    
    (match (map-get? pattern-registry { pattern-name: pattern })
      pattern-data
        (map-set pattern-registry
          { pattern-name: pattern }
          {
            obsolescence-score: (get obsolescence-score pattern-data),
            discovery-count: (+ (get discovery-count pattern-data) u1),
            first-discovered: (get first-discovered pattern-data)
          }
        )
      (map-set pattern-registry
        { pattern-name: pattern }
        {
          obsolescence-score: obsolescence-score,
          discovery-count: u1,
          first-discovered: current-time
        }
      )
    )
    
    (var-set total-fossils new-fossil-id)
    (var-set total-excavations (+ (var-get total-excavations) u1))
    (var-set global-obsolescence-score (+ (var-get global-obsolescence-score) obsolescence-score))
    
    (ok new-fossil-id)
  )
)

(define-public (analyze-fossil (fossil-id uint))
  (let
    (
      (fossil (unwrap! (map-get? tab-fossils { fossil-id: fossil-id }) err-not-found))
      (age (calculate-age (get timestamp fossil)))
      (new-classification (determine-classification (get obsolescence-score fossil) age))
      (caller tx-sender)
    )
    (map-set tab-fossils
      { fossil-id: fossil-id }
      (merge fossil {
        excavation-count: (+ (get excavation-count fossil) u1),
        last-analyzed: stacks-block-height,
        classification: new-classification
      })
    )
    
    (match (map-get? user-statistics { user: caller })
      user-stats
        (map-set user-statistics
          { user: caller }
          (merge user-stats {
            total-excavations: (+ (get total-excavations user-stats) u1),
            total-analysis-time: (+ (get total-analysis-time user-stats) age)
          })
        )
      true
    )
    
    (var-set total-excavations (+ (var-get total-excavations) u1))
    (ok new-classification)
  )
)

(define-public (update-pattern-score (pattern (string-ascii 64)) (new-score uint))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (<= new-score u100) err-invalid-input)
    
    (match (map-get? pattern-registry { pattern-name: pattern })
      pattern-data
        (begin
          (map-set pattern-registry
            { pattern-name: pattern }
            (merge pattern-data { obsolescence-score: new-score })
          )
          (ok true)
        )
      err-not-found
    )
  )
)

;; Read-only functions
(define-read-only (get-fossil-details (fossil-id uint))
  (ok (map-get? tab-fossils { fossil-id: fossil-id }))
)

(define-read-only (get-fossil-age (fossil-id uint))
  (let
    (
      (fossil (unwrap! (map-get? tab-fossils { fossil-id: fossil-id }) err-not-found))
    )
    (ok (calculate-age (get timestamp fossil)))
  )
)

(define-read-only (get-fossil-classification (fossil-id uint))
  (let
    (
      (fossil (unwrap! (map-get? tab-fossils { fossil-id: fossil-id }) err-not-found))
    )
    (ok (get classification fossil))
  )
)

(define-read-only (get-user-statistics (user principal))
  (ok (map-get? user-statistics { user: user }))
)

(define-read-only (get-pattern-data (pattern (string-ascii 64)))
  (ok (map-get? pattern-registry { pattern-name: pattern }))
)

(define-read-only (get-total-fossils)
  (ok (var-get total-fossils))
)

(define-read-only (get-total-excavations)
  (ok (var-get total-excavations))
)

(define-read-only (get-global-obsolescence-score)
  (ok (var-get global-obsolescence-score))
)

(define-read-only (calculate-average-obsolescence)
  (let
    (
      (total (var-get total-fossils))
      (global-score (var-get global-obsolescence-score))
    )
    (if (> total u0)
      (ok (/ global-score total))
      (ok u0)
    )
  )
)

(define-read-only (is-prehistoric (fossil-id uint))
  (let
    (
      (fossil (unwrap! (map-get? tab-fossils { fossil-id: fossil-id }) err-not-found))
    )
    (ok (is-eq (get classification fossil) classification-prehistoric))
  )
)

;; title: tab-fossil-carbon-dating
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

