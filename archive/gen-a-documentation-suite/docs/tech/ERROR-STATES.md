# Error States
| ID | Case | Detect | User sees | Recovery / retry / fallback | Log | Test |
|---|---|---|---|---|---|---|
| E-01 | loading failure | threaded status FAILED | dialog | Retry or Menu | path, status | TC-ERR-1 |
| E-02 | missing resource | build validator, null load | same as E-01 | Menu; block release | path | TC-ERR-1 |
| E-03 | invalid scene | instantiate returns null or no VehicleBody3D | dialog | Menu | scene | TC-ERR-1 |
| E-04 | vehicle spawn fails or falls | no wheel contact for 3 s / kill plane | toast | respawn once, then Menu | spawn id | TC-VEH-5 |
| E-05 | invalid mission | validator | job disabled with message | Jobs | field | TC-MIS-4 |
| E-06 | save corrupt | parse/validate | S25 | backup or new | reason | TC-SAV-2 |
| E-07 | save write fails | Error code | banner | retry next save point; keep old | code | TC-SAV-3 |
| E-08 | unsupported renderer | engine falls back or fails to start | OS message if engine cannot start | Compatibility fallback setting | renderer | TC-REN-1 |
| E-09 | audio init fails | engine log | game runs silent | none | engine log | manual |
| E-10 | no touch and no controller/keyboard | input probe | prompt | wait | type | TC-CTL-6 |
| E-11 | controller disconnect | joy_connection_changed | pause | resume by touch | id | TC-CTL-6 |
| E-12 | invalid setting | range check | silent default | write corrected | key | TC-SAV-2 |
| E-13 | level transition fails | state timeout 30 s | dialog | Menu | state | TC-ERR-1 |
| E-14 | cleanup failure | orphan node count rises | none | release blocker | counts | TC-PERF-3 |
