# Architecture (local usage)

```
caller --typed questions--> 127.0.0.1:8090 (upstream laya-serve, CPU, localhost)
   +-- compare vs other small encoders; agreement = weak evidence
   +-- held-out evaluation required per task type
   +-- abstain/escalate on low confidence / ambiguity
```

Boundaries: localhost only; no upstream code/weights/data vendored here.
