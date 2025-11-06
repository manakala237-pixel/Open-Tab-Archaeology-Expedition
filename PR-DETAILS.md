## Description

This PR introduces two smart contracts that transform browser tab management into blockchain-tracked productivity metrics. The contracts work together to provide archaeological analysis of forgotten tabs and quantify the mental overhead of RAM hoarding.

## Changes Made

### New Contracts

#### 1. `tab-fossil-carbon-dating.clar` (327 lines)
A comprehensive tab tracking system that assigns obsolescence scores based on web design patterns.

**Key Features:**
- Registers browser tabs as "fossils" with URL and pattern metadata
- Classifies tabs into age categories (fresh, recent, aged, ancient, prehistoric)
- Tracks 8 distinct obsolete web patterns (Flash, Marquee, Frames, etc.)
- Maintains per-user statistics including discovery counts and analysis time
- Provides pattern registry for tracking design trend obsolescence
- Calculates global and per-user obsolescence metrics

**Public Functions:**
- `register-tab-fossil` - Records new tab with pattern analysis
- `analyze-fossil` - Re-evaluates tab classification based on age
- `update-pattern-score` - Owner-only function to adjust pattern scores

**Read-only Functions:**
- `get-fossil-details` - Retrieves complete tab information
- `get-fossil-age` - Calculates current age of tab
- `get-fossil-classification` - Returns classification level
- `get-user-statistics` - User-specific metrics
- `get-pattern-data` - Pattern registry information
- `calculate-average-obsolescence` - Global statistics
- `is-prehistoric` - Classification check

#### 2. `memory-leak-to-life-leak-converter.clar` (357 lines)
Converts RAM consumption into quantified productivity loss metrics.

**Key Features:**
- Records memory usage sessions with context switch tracking
- Calculates hours lost based on RAM consumption algorithms
- Assigns severity levels (minimal to catastrophic) based on thresholds
- Tracks productivity impact including cognitive load and context switches
- Maintains session history for longitudinal analysis
- Calculates life quality scores inversely proportional to memory waste
- Provides global statistics across all users

**Public Functions:**
- `record-memory-session` - Logs RAM usage with productivity calculations
- `update-session-duration` - Updates session time information
- `adjust-conversion-rate` - Owner-only rate adjustment

**Read-only Functions:**
- `get-session-details` - Session information
- `get-user-analytics` - Comprehensive user metrics
- `get-user-hours-lost` - Total productivity loss
- `get-session-history` - Historical session data
- `calculate-average-memory-per-session` - Global averages
- `calculate-average-hours-lost` - Average productivity loss
- `get-life-quality-score` - Quality of life metric
- `estimate-hours-for-memory` - Predictive calculations
- `get-severity-level` - RAM severity assessment

### Contract Design

Both contracts follow best practices:
- Clean, readable Clarity syntax
- No cross-contract calls or trait dependencies
- Comprehensive error handling with descriptive constants
- Gas-efficient data structures using maps
- Proper input validation with `asserts!`
- Complete test scaffolding generated

### Technical Details

**Data Structures:**
- Multiple maps for different entity types (fossils, users, patterns, sessions, analytics)
- Efficient key-value storage minimizing blockchain bloat
- Strategic use of `uint` for metrics and timestamps
- String types appropriately sized for URLs and pattern names

**Algorithm Highlights:**
- Age calculation based on Stacks block height
- Multi-factor obsolescence scoring system
- Productivity impact calculations considering cognitive load
- Life quality scoring inversely proportional to losses

## Testing

All contracts pass `clarinet check` validation with:
- ✔ 2 contracts checked successfully
- Syntax validation complete
- Type checking passed
- Minor warnings for unchecked data (intentional design)

## Configuration

Updated files:
- `Clarinet.toml` - Added both contracts to project configuration
- Test files generated for both contracts
- All contracts use `.clar` extension

## Impact

This implementation provides:
- 684+ total lines of production Clarity code
- Complete tracking system for digital archaeology
- Quantifiable productivity metrics
- Scalable foundation for browser behavior analysis
- Educational example of Clarity best practices

## Next Steps

- Write comprehensive unit tests in TypeScript
- Deploy to devnet for integration testing
- Add frontend integration for real browser monitoring
- Consider adding analytics dashboard contract
- Potential trait implementation for extensibility

## Notes

- Contracts are standalone with no dependencies
- Owner-only functions limited to rate adjustments and pattern updates
- All user functions publicly accessible
- Designed for clarity and maintainability over premature optimization
