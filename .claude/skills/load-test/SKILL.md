---
name: load-test
description: Design and execute load tests with ramp-up scenarios
argument-hint: "<target-url>"
disable-model-invocation: true
user-invocable: true
---

# Load Testing

1. Design multi-stage load test for $ARGUMENTS:
   - **Warm-up**: 10 VUs, 1 minute
   - **Ramp**: 10→100 VUs over 3 minutes
   - **Sustained**: 100 VUs for 5 minutes
   - **Spike**: 100→300 VUs over 1 minute
   - **Recovery**: 300→50 VUs over 2 minutes
2. Define success criteria (SLAs):
   - p95 < 1s during sustained
   - Error rate < 0.1% during sustained
   - Recovery to baseline within 2 minutes after spike
3. Execute using k6 or Artillery
4. Report:
   - Peak throughput (requests/second)
   - Breaking point (where errors spike)
   - Error rates per stage
   - Resource utilization patterns
   - Time to recovery after spike
