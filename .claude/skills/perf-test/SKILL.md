---
name: perf-test
description: Create and run performance tests
argument-hint: "<endpoint or scenario>"
disable-model-invocation: true
user-invocable: true
---

# Performance Testing

1. Generate a k6 or Artillery test script for $ARGUMENTS
2. Configure stages:
   - **Ramp-up**: 0→10 VUs over 1 minute
   - **Sustained**: 10 VUs for 3 minutes
   - **Cool-down**: 10→0 VUs over 30 seconds
3. Set thresholds:
   - p95 response time < 500ms
   - Error rate < 1%
   - Request rate > 50 req/s
4. Run the test and collect results
5. Report:
   - Response times: p50, p95, p99
   - Throughput: requests/second
   - Error rate and error types
   - Slowest endpoints (if multiple)
6. Compare against previous baseline if available
7. Suggest optimizations for any failed thresholds
