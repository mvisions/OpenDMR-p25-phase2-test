# v0.10.2 P25 Phase 2 RC1 - TEST

## Advertencia / Warning / Предупреждение / 警告

**Versión experimental y no oficial. Instálala bajo tu propia responsabilidad.**
Los autores y colaboradores no se hacen responsables de equipos bloqueados,
pérdida de calibración, canales, configuración, datos, audio, daños o cualquier
otro problema. Haz copias de seguridad completas antes de actualizar y no uses
esta versión para comunicaciones críticas o de emergencia.

**Experimental and unofficial test firmware. Install entirely at your own risk.**
The authors and contributors are not responsible for bricked radios, loss of
calibration, channels, settings, data, audio, damage or any other problem.
Make complete backups before updating and do not use it for critical or
emergency communications.

**Экспериментальная неофициальная версия. Установка выполняется на свой риск.**
Авторы не отвечают за блокировку радиостанции, потерю калибровки, каналов,
настроек, данных, звука или повреждения. Перед установкой сделайте полную
резервную копию.

**实验性非官方测试固件，安装风险由用户自行承担。** 作者和贡献者不对设备
变砖、校准、频道、设置、数据丢失或设备损坏负责。升级前请完整备份，不要
用于关键或紧急通信。

## Documentación

- [Español](README.md)
- [English](README.en.md)
- [Русский](README.ru.md)
- [简体中文](README.zh-CN.md)

Lee las instrucciones completas antes de instalar. Comprueba SHA-256, conserva
el firmware original y respeta el procedimiento de recuperación de tu modelo.

## Implementación Phase 2

Esta RC incluye una arquitectura experimental de recepción P25 Phase 2,
construida por capas y mantenida separada de FM, DMR, P25 Phase 1 y transmisión:

### Trunking y planes TDMA

- Identificación de planes TDMA mediante `IDEN_UP_TDMA`.
- Resolución de frecuencia usando base, separación y número de canal.
- Estado independiente de llamadas TDMA.
- Conservación de slot, canal, talkgroup, opciones de servicio y source ID.
- Filtrado de llamadas por talkgroup y slot.
- Grants de grupo y actualizaciones de grants.
- Seguimiento de usuarios y source ID.
- Parseo de Network Status Broadcast implícito y explícito.
- Contexto de identidad de red con WACN, System ID y Color Code.

### Sincronización y señal

- Decodificación ISCH.
- Corrección Golay.
- Sincronización de superframe.
- Identificación de slot par e impar.
- Extracción de subframes.
- Clasificación de slot types:
  - Voice 4V.
  - Voice 2V.
  - MAC PTT.
  - MAC END.
  - MAC IDLE.
  - MAC ACTIVE.
  - MAC HANGTIME.
  - MAC SIGNALING.
  - MAC END CONT.
- Preparación de demodulación diferencial H-DQPSK.

### MAC y scrambling

- Dispatcher separado para voz y MAC.
- Parseo de opcodes MAC.
- Empaquetado MSB-first de dibits.
- Generación y seguimiento de semilla PN44.
- PN44 descrambler con offset configurable.
- Validación de contexto de red.

### FEC

- Decodificador trellis parametrizado.
- Soporte de dibits borrados.
- Límite seguro de etapas.
- Adaptador Reed-Solomon parametrizado.
- Validación de símbolos de 6 bits.
- Corrección de errores de símbolos.
- Conversión de cuatro símbolos de 6 bits a tres bytes.
- Deinterleaver genérico mediante tabla externa.
- Validación de índices fuera de rango y duplicados.
- Pipeline MAC configurable:

```text
dibits
  -> PN44 descramble
  -> deinterleave
  -> trellis
  -> símbolos Reed-Solomon
  -> empaquetado MAC
```

La tabla de interleaving, el offset PN, la sincronización H-DQPSK y la
geometría FEC exacta no se han inventado. Deben confirmarse con una captura
Phase 2 válida o con una especificación verificable antes de declarar
recepción Phase 2 funcional en hardware.

## Validación realizada

- Tests host P25 completos: correctos.
- Tests de ISCH, MAC, PN44, descrambling, trellis, Reed-Solomon y pipeline:
  correctos.
- Tests negativos de capacidad, índices inválidos y símbolos fuera de rango:
  correctos.
- Compilación completa del firmware: correcta.
- FM, DMR, P25 Phase 1 y transmisión existentes permanecen separados.
- La transmisión P25 Phase 2 no está habilitada.
- La recepción Phase 2 en el DM-32/DM-32UV todavía no está confirmada.

## Comentarios, capturas y vídeos

Abre un [Issue](https://github.com/mvisions/OpenDMR-p25-phase2-test/issues)
con el modelo, versión, fecha, frecuencia, NAC, WACN, System ID y talkgroup
cuando estén disponibles. Indica si funcionan FM, DMR y P25 Phase 1 después de
la actualización.

Incluye, si es posible:

- Capturas de pantalla.
- Fotografías de la pantalla del equipo.
- Vídeos del primer arranque y de las pruebas.
- Logs del programador.
- Capturas RF o IQ.
- SHA-256 del firmware utilizado.
- Descripción de reinicios, bloqueos, pérdida de canales o cortes de audio.

No publiques números de serie, claves, datos personales ni copias privadas del
CPS. Una confirmación de Phase 2 debe demostrar que la señal es TDMA Phase 2
y no Phase 1.

## Herramientas auxiliares

La release incluye `tools.zip` con herramientas creadas para esta prueba:

- `verify_firmware.sh`: verifica las sumas SHA-256 de los binarios.
- `run_host_tests.sh`: ejecuta los tests host P25 si se dispone del árbol
  fuente local.
- `new_issue_report.sh`: genera una plantilla de informe para GitHub Issues.

No se incluyen herramientas propietarias, credenciales, claves ni programas
de terceros.

## CPS

La release incluye [OpenDMR CPS](cps/opendmr-cps.html), una aplicación web
autocontenida que se abre con Chrome o Edge. Permite leer y escribir el
codeplug, canales, zonas y configuración compatible mediante el cable de
programación.

El CPS no elimina la obligación de hacer una copia completa de las dos
memorias Flash antes de actualizar. Para escribir firmware, utiliza únicamente
el procedimiento compatible con el modelo y las herramientas de recuperación
descritas en las instrucciones del proyecto. Verifica siempre la suma:

```text
1ea5516d1e775dbb1a834aecf232b0d4fd34829c6b99afe9016430e31c17dc21  cps/opendmr-cps.html
```
