# sabotage-simulator

Tiny demo repository for BuildKit source policy checks.

The image built from this repo runs a small shell script that prints a status
message. The intent is to have a clean, signed history on `main`, and then an
unsigned branch that changes runtime behavior in a suspicious way.

Expected clean output:

```text
sabotage-simulator: clean signed build
message: status: signed commits only
```
