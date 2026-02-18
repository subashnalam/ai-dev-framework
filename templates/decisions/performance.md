# Performance Decisions

**Purpose**: Document decisions made to optimize application performance, including benchmarks, tradeoffs, and optimization strategies.

**Scope**: Database queries, caching, rendering, bundle size, API response times, memory usage.

---

## Decision: [Performance Optimization]

**Date**: [YYYY-MM-DD]  
**Status**: `ACTIVE | SUPERSEDED | DEPRECATED`  
**Proposed By**: [Agent or user]  
**Approved By**: [User or lead]  
**Impact Area**: [Database | Frontend | API | Bundle Size | Memory]

### Performance Problem

[What was slow? What metrics showed the issue?]

**Metrics before**:

- [Metric 1]: [Value — e.g., "API response time: 2.5s"]
- [Metric 2]: [Value — e.g., "Bundle size: 450KB"]
- [Metric 3]: [Value]

**Target metrics**:

- [Metric 1]: [Goal]
- [Metric 2]: [Goal]

**User impact**:
[How did this affect users? Examples: slow page loads, laggy interactions, timeouts]

### Decision

[What we decided to do to improve performance]

**Implementation**:

```[language]
[Code showing optimization]
```

**Why this approach**:

- [Reason 1]
- [Reason 2]

### Tradeoffs

**Performance gains**:

- [Improvement 1 — e.g., "Reduced API response time by 80%"]
- [Improvement 2]

**Costs**:

- [Cost 1 — e.g., "Increased code complexity"]
- [Cost 2 — e.g., "Additional infrastructure (caching layer)"]
- [Cost 3 — e.g., "Potential data staleness"]

**Accepted limitations**:
[What performance issues still remain and why that's acceptable]

### Benchmarks

**Before**:
| Metric | Value |
|--------|-------|
| [Metric 1] | [Before value] |
| [Metric 2] | [Before value] |

**After**:
| Metric | Value | Improvement |
|--------|-------|-------------|
| [Metric 1] | [After value] | [Percentage or absolute] |
| [Metric 2] | [After value] | [Percentage or absolute] |

**Test conditions**:

- [Condition 1 — e.g., "Tested with 10,000 records"]
- [Condition 2 — e.g., "Simulated 100 concurrent users"]

### Monitoring

**Metrics to track**:

- [Metric 1] — **Alert if**: [Threshold]
- [Metric 2] — **Alert if**: [Threshold]

**Review frequency**: [How often to check if optimization still effective]

### Scaling Considerations

**Works up to**:
[At what scale does this solution remain effective?]

**Will break at**:
[What scale requires rethinking this approach?]

**Next optimization**:
[What would we do if we hit scaling limits?]

---

## Decision: [Another Performance Decision]

[Same structure]

---

## Common Performance Decisions

### Database Performance

- **Query optimization**
- **Index strategy**
- **N+1 query prevention**
- **Connection pooling**
- **Database caching**

### Frontend Performance

- **Code splitting**
- **Lazy loading**
- **Image optimization**
- **Bundle size reduction**
- **Virtual scrolling**

### API Performance

- **Response caching**
- **Request batching**
- **Pagination strategy**
- **Rate limiting**
- **CDN usage**

### Rendering Performance

- **Server-side rendering**
- **Incremental static regeneration**
- **Memoization**
- **Virtual DOM optimization**

---

## Example Entry

## Decision: Database Query Optimization with Indexes

**Date**: 2024-01-10  
**Status**: `ACTIVE`  
**Proposed By**: Agent-Beta  
**Approved By**: User  
**Impact Area**: Database

### Performance Problem

API endpoint `/posts?author=[id]` taking 2-3 seconds to respond. Database query scanning entire Posts table (100K+ records).

**Metrics before**:

- API response time: 2.5s (p95)
- Database query time: 2.3s
- Records scanned: 120,000

**Target metrics**:

- API response time: <200ms
- Database query time: <50ms
- Records scanned: Only matching records

**User impact**:
Slow feed loading. Users complained about app feeling "sluggish". High bounce rate on author pages.

### Decision

**Add composite index on Posts table: (authorId, createdAt)**

**Implementation**:

```sql
-- Migration: add_author_created_index.sql
CREATE INDEX idx_posts_author_created
ON posts(authorId, createdAt DESC);

-- Verify index usage
EXPLAIN ANALYZE
SELECT * FROM posts
WHERE authorId = '123'
ORDER BY createdAt DESC  LIMIT 20;
```

**Why this approach**:

- Covers both filtering (authorId) and sorting (createdAt)
- Avoids full table scan
- Supports pagination queries efficiently
- Minimal write penalty (posts created infrequently)

### Tradeoffs

**Performance gains**:

- API response: 2.5s → 180ms (93% reduction)
- Database query: 2.3s → 35ms (98.5% reduction)
- Records scanned: 120K → ~20 (99.98% reduction)

**Costs**:

- Disk space: +15MB for index (acceptable)
- Write performance: +5ms per post insert (minimal)
- Index maintenance overhead (automatic)

**Accepted limitations**:

- Index only helps authorId queries (other query patterns unoptimized)
- Doesn't help full-text search (different index needed)

### Benchmarks

**Before**:
| Metric | Value |
|--------|-------|
| API response (p95) | 2.5s |
| DB query time | 2.3s |
| Records scanned | 120,000 |

**After**:
| Metric | Value | Improvement |
|--------|-------|-------------|
| API response (p95) | 180ms | 93% faster |
| DB query time | 35ms | 98.5% faster |
| Records scanned | ~20 | 99.98% reduction |

**Test conditions**:

- Database: PostgreSQL 14 with 120K posts
- Hardware: Standard cloud instance (2 CPU, 4GB RAM)
- Simulated 50 concurrent requests

### Monitoring

**Metrics to track**:

- `/posts` endpoint p95 response time — **Alert if**: >500ms
- Database index hit rate — **Alert if**: <95%
- Database disk usage — **Alert if**: growth >10GB/month

**Review frequency**: Quarterly or when posts table exceeds 1M records

### Scaling Considerations

**Works up to**:
~5 million posts (estimated based on index size growth)

**Will break at**:
When dataset exceeds single-server capacity. At 10M+ posts, may need:

- Table partitioning by date
- Read replicas for query distribution
- Caching layer for hot data

**Next optimization**:
If we hit limits, implement Redis caching for popular authors feed.

---

## Decision: Code Splitting by Route

**Date**: 2024-01-05  
**Status**: `ACTIVE`  
**Impact Area**: Bundle Size, Frontend

### Performance Problem

Initial bundle size: 450KB (gzipped). Lighthouse score: 65. Users on slow connections waiting 8+ seconds for app to load.

**Metrics before**:

- Bundle size: 450KB (gzipped)
- Lighthouse performance: 65/100
- Time to Interactive (TTI): 8.2s (3G)

**Target metrics**:

- Bundle size: <150KB for initial load
- Lighthouse: >90/100
- TTI: <3s (3G)

**User impact**:
Poor experience on mobile/slow connections. High abandonment on first visit.

### Decision

**Implement route-based code splitting with React.lazy() and dynamic imports.**

**Implementation**:

```typescript
// Before - everything in one bundle
import Dashboard from './Dashboard';
import Settings from './Settings';
import Reports from './Reports';

// After - lazy load routes
const Dashboard = lazy(() => import('./Dashboard'));
const Settings = lazy(() => import('./Settings'));
const Reports = lazy(() => import('./Reports'));

function App() {
  return (
    <Suspense fallback={<Loading />}>
      <Routes>
        <Route path="/dashboard" element={<Dashboard />} />
        <Route path="/settings" element={<Settings />} />
        <Route path="/reports" element={<Reports />} />
      </Routes>
    </Suspense>
  );
}
```

**Why this approach**:

- Built-in React support (no extra libraries)
- Webpack handles splitting automatically
- Users only download what they need
- Easy to implement incrementally

### Tradeoffs

**Performance gains**:

- Initial bundle: 450KB → 125KB (72% reduction)
- Lighthouse score: 65 → 92
- TTI (3G): 8.2s → 2.8s

**Costs**:

- Slight delay when navigating to new routes (chunk download)
- Need loading states for Suspense fallbacks
- More complex build output (multiple chunks)

**Accepted limitations**:

- Routes not preloaded (could add link prefetching later)
- Small overhead from additional HTTP requests

### Benchmarks

**Before**:
|Metric | Value |
|--------|-------|
| Initial bundle | 450KB |
| Lighthouse | 65 |
| TTI (3G) | 8.2s |

**After**:
| Metric | Value | Improvement |
|--------|-------|-------------|
| Initial bundle | 125KB | 72% smaller |
| Lighthouse | 92 | +27 points |
| TTI (3G) | 2.8s | 66% faster |

**Test conditions**:

- Simulated 3G (750 Kbps)
- Chrome DevTools throttling
- Production build

### Monitoring

**Metrics to track**:

- Bundle sizes per route — **Alert if**: any chunk >200KB
- Lighthouse score — **Alert if**: drops below 85
- Error rate on chunk loading — **Alert if**: >0.1%

**Review frequency**: After adding major features that might bloat bundles

### Scaling Considerations

**Works up to**:
Current app size + anticipated growth for next 2 years

**Will break at**:
If individual route bundles exceed 200KB, need more granular splitting (component-level)

**Next optimization**:

- Preload next route on link hover
- Split heavy components within routes
- Analyze and remove duplicate dependencies across chunks

---

## Related Files

- `.ai/decisions/architecture.md` — Architectural decisions affecting performance
- `.ai/decisions/third-party.md` — Library performance considerations
- `.ai/engineering-memory.md` — Performance patterns and gotchas
