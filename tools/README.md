# OpenDMR P25 Phase 2 RC1 - tools

Herramientas auxiliares creadas para esta pre-release.

## Contenido

- `verify_firmware.sh`: verifica SHA-256 de los binarios del firmware.
- `run_host_tests.sh`: ejecuta la suite host P25 cuando se dispone del árbol
  fuente local de OpenDMR.
- `new_issue_report.sh`: genera una plantilla de informe para adjuntarla a
  un Issue de GitHub.

Estas herramientas son auxiliares y no sustituyen al programador, al
procedimiento de recuperación ni a las instrucciones del fabricante.

## Uso

Desde esta carpeta:

```bash
./verify_firmware.sh ../firmware
./run_host_tests.sh /ruta/al/OpenDMR-p25-0.10.2
./new_issue_report.sh > issue-report.txt
```

No se incluyen herramientas propietarias, credenciales, claves ni programas
de terceros.
