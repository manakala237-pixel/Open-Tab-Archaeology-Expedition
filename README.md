# Open-Tab-Archaeology-Expedition

> Excavates browser tabs dating back to when you thought you'd 'come back to this'.

## Overview

Open-Tab-Archaeology-Expedition is a blockchain-based system built on the Stacks network using Clarity smart contracts. This project implements two innovative contracts that humorously tackle the universal problem of browser tab management while demonstrating practical blockchain functionality for tracking digital behaviors and resource management.

## Description

This system leverages blockchain technology to create an immutable record of browser tab archaeology - cataloging those tabs we all keep open indefinitely "just in case." By converting browser tab management into trackable, analyzable blockchain data, we can finally measure the true cost of digital hoarding.

## Smart Contracts

### 1. tab-fossil-carbon-dating

**Purpose:** Determines the age of browser tabs by analyzing obsolete web design patterns.

**Key Features:**
- Records and timestamps individual browser tabs
- Analyzes web design patterns to estimate tab age
- Assigns "fossil" classifications based on obsolescence
- Maintains historical records of tab archeology discoveries
- Provides tab age metrics and statistics

**Core Functionality:**
- Register new tab fossils with URL and initial pattern data
- Update pattern analysis as tabs age
- Query tab age and classification status
- Generate reports on oldest tabs discovered
- Track total tabs excavated per user

### 2. memory-leak-to-life-leak-converter

**Purpose:** Translates RAM usage into hours of productive thought lost to browser tab accumulation.

**Key Features:**
- Tracks RAM consumption per browser session
- Converts memory usage to productivity metrics
- Maintains historical productivity loss data
- Calculates cumulative life hours lost
- Provides comparative analytics across users

**Core Functionality:**
- Record RAM usage snapshots with timestamps
- Calculate productivity conversion rates
- Query total life hours lost per user
- Generate productivity loss reports
- Track global statistics across all users

## Technical Architecture

### Technology Stack
- **Blockchain:** Stacks Network
- **Smart Contract Language:** Clarity
- **Development Framework:** Clarinet
- **Testing:** Clarinet test suite

### Contract Design Principles
- Clean, readable Clarity code
- No cross-contract dependencies
- No trait implementations
- Simple data structures for optimal performance
- Comprehensive error handling
- Gas-efficient operations

## Getting Started

### Prerequisites
- Clarinet installed ([Installation Guide](https://docs.hiro.so/clarinet))
- Node.js and npm
- Git

### Installation

```bash
# Clone the repository
git clone https://github.com/manakala237-pixel/Open-Tab-Archaeology-Expedition.git

# Navigate to project directory
cd Open-Tab-Archaeology-Expedition

# Install dependencies
npm install

# Check contract syntax
clarinet check
```

### Running Tests

```bash
# Run all tests
clarinet test

# Check contract syntax
clarinet check
```

### Deployment

```bash
# Deploy to devnet
clarinet integrate

# Deploy to testnet (requires configuration)
clarinet deploy --testnet
```

## Usage Examples

### Tab Fossil Carbon Dating

```clarity
;; Register a new tab fossil
(contract-call? .tab-fossil-carbon-dating register-tab 
  "https://web-archive.example.com" 
  "flash-player-required")

;; Check tab age
(contract-call? .tab-fossil-carbon-dating get-tab-age u1)

;; Get fossil classification
(contract-call? .tab-fossil-carbon-dating classify-fossil u1)
```

### Memory Leak to Life Leak Converter

```clarity
;; Record RAM usage
(contract-call? .memory-leak-to-life-leak-converter record-memory-usage u2048)

;; Check hours lost
(contract-call? .memory-leak-to-life-leak-converter get-hours-lost tx-sender)

;; Get productivity report
(contract-call? .memory-leak-to-life-leak-converter generate-report tx-sender)
```

## Project Structure

```
Open-Tab-Archaeology-Expedition/
├── contracts/
│   ├── tab-fossil-carbon-dating.clar
│   └── memory-leak-to-life-leak-converter.clar
├── tests/
│   ├── tab-fossil-carbon-dating.test.ts
│   └── memory-leak-to-life-leak-converter.test.ts
├── settings/
│   ├── Devnet.toml
│   ├── Testnet.toml
│   └── Mainnet.toml
├── Clarinet.toml
├── package.json
├── vitest.config.js
└── README.md
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is open source and available under the MIT License.

## Acknowledgments

- Built with [Clarinet](https://github.com/hirosystems/clarinet)
- Powered by [Stacks Blockchain](https://www.stacks.co/)
- Inspired by the universal struggle with browser tab management

## Contact

Project Link: [https://github.com/manakala237-pixel/Open-Tab-Archaeology-Expedition](https://github.com/manakala237-pixel/Open-Tab-Archaeology-Expedition)

---

*Remember: Every open tab is a story untold, a memory unlived, and a few megabytes of RAM you'll never get back.*
