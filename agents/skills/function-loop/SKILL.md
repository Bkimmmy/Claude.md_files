---
name: function-loop
description: Use when implementing or fixing a function, route, script, or workflow and you should run a real check, compare actual versus expected behavior, and iterate until it works or a real blocker remains.
---

1. Identify the closest real end-to-end check.
2. Run it and capture the actual result.
3. Compare the actual result to the expected result.
4. If the result is wrong, fix the code and test again.
5. Stop only when it works or when a real blocker prevents further progress.
6. If blocked, say exactly what blocked the check and what was validated instead.
