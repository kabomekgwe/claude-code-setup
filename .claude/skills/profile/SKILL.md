---
name: profile
description: Profile code for performance bottlenecks
argument-hint: "<file-or-endpoint>"
disable-model-invocation: true
user-invocable: true
---

# Performance Profiling

1. **Identify target** from $ARGUMENTS (file, function, or HTTP endpoint)
2. **Run appropriate profiler**:
   - Node.js: `node --prof app.js` + `node --prof-process`
   - Python: `python -m cProfile -o profile.out script.py`
   - Browser: suggest Lighthouse or Chrome DevTools Performance tab
3. **Analyze results**:
   - Top 10 functions by cumulative time
   - Top 5 functions by self time (actual bottlenecks)
   - Memory allocation hotspots
   - I/O wait times
4. **Suggest optimizations** for each bottleneck:
   - Caching for repeated expensive computations
   - Lazy loading for unused modules
   - Connection pooling for database calls
   - Streaming for large data processing
5. **Estimate impact**: expected improvement from each optimization
