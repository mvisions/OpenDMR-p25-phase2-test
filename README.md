# OpenDMR P25 Phase 2 - versión de prueba

Firmware experimental para Baofeng DM-32/DM-32UV.

Idiomas: [English](README.en.md) · [Русский](README.ru.md) · [简体中文](README.zh-CN.md)

> **ADVERTENCIA IMPORTANTE**
>
> Esta versión no es oficial ni estable. Es software experimental y se
> distribuye **sin ninguna garantía**. Los autores y colaboradores no se
> hacen responsables de equipos bloqueados, pérdida de calibración, pérdida
> de canales, pérdida de datos, daños, errores de audio o cualquier otro
> problema que pueda producirse durante o después de la actualización.
>
> Instálalo únicamente si aceptas todos los riesgos. No uses esta versión
> para comunicaciones de emergencia o críticas.

## Antes de instalar

1. Confirma que tu equipo es un Baofeng DM-32/DM-32UV compatible.
2. Lee el manual del programador y del procedimiento de recuperación de tu
   equipo.
3. Haz una copia completa del firmware original.
4. Haz una copia de seguridad de canales, zonas, contactos, calibración y
   cualquier configuración del CPS.
5. Guarda las copias fuera del equipo y comprueba que pueden restaurarse.
6. Utiliza una batería suficientemente cargada y no interrumpas el cable,
   la alimentación ni el proceso de escritura.
7. No actualices equipos de terceros sin su autorización expresa.

La instalación debe realizarse únicamente con el procedimiento y las
herramientas compatibles con tu modelo. Este repositorio no sustituye al
manual del fabricante ni al del programador.

## Firmware

El archivo recomendado para el procedimiento normal del DM-32UV es:

```text
firmware/opendmr_BFUV32.bin
```

También se incluye el binario sin la cabecera del paquete:

```text
firmware/opendmr.bin
```

La release incluye [tools.zip](tools.zip) con herramientas auxiliares creadas
para verificar el firmware, ejecutar los tests host y generar informes para
GitHub Issues.

También se incluye [OpenDMR CPS](cps/opendmr-cps.html). Se abre directamente
con Chrome o Edge y permite leer y escribir el codeplug, canales, zonas y
configuración compatible. El CPS no sustituye la copia de seguridad ni las
instrucciones de recuperación; comprueba el SHA-256 antes de usarlo.

Comprueba siempre la suma SHA-256 antes de instalar:

```text
47c1f68cf02032a61acb289bfcb9fe661cc42a21d32cfd9da62a3b4196001f46  firmware/opendmr_BFUV32.bin
8451212a30b187b94ec489c31cbaed5e981994803a89801c0e3464f0fd9a9733  firmware/opendmr.bin
```

Versión:

```text
v0.10.2-p25-phase2-rc1
```

## Qué se ha implementado

Esta versión contiene una implementación experimental y aislada de las
capas de recepción P25 Phase 2:

- Seguimiento de planes TDMA mediante `IDEN_UP_TDMA`.
- Decodificación ISCH con corrección Golay.
- Sincronización de superframe.
- Demodulación diferencial H-DQPSK preparada.
- Extracción de subframes y clasificación de slot types.
- Separación entre voz, MAC, PTT, END, IDLE y señalización.
- Grants de grupo y actualizaciones de grants.
- Estado de llamadas TDMA por slot y talkgroup.
- Parseo de Network Status Broadcast.
- Generación y seguimiento de identidad de red.
- Scrambler/descrambler PN44.
- Decodificador trellis parametrizado.
- Adaptador Reed-Solomon para símbolos de 6 bits.
- Deinterleaver parametrizado mediante tabla externa.
- Pipeline configurable:

```text
dibits
  -> PN44 descramble
  -> deinterleave
  -> trellis
  -> símbolos Reed-Solomon
  -> empaquetado MAC
```

La geometría exacta de Phase 2 no se ha fijado arbitrariamente. El pipeline
permite configurarla cuando exista una captura o una especificación que
confirme la sincronización, el interleaving, el offset PN y la geometría FEC.

## Funciones que deben permanecer protegidas

La prueba debe comprobar especialmente que siguen funcionando:

- FM broadcast.
- FM convencional.
- DMR.
- P25 Phase 1.
- P25 Phase 1 Trunking.
- Transmisión existente.
- Canales, zonas y configuración guardada.

La transmisión P25 Phase 2 no está habilitada.

## Cómo informar de un resultado

Abre un issue en este repositorio e incluye, si es posible:

```text
Modelo:
Versión instalada:
Fecha de prueba:
País/ciudad:
Modo probado: FM / DMR / P25 Phase 1 / P25 Trunk / P25 Phase 2
Frecuencia:
NAC:
WACN:
System ID:
Talkgroup:
Resultado:
¿FM sigue funcionando?:
¿DMR sigue funcionando?:
¿P25 Phase 1 sigue funcionando?:
¿Se perdieron canales o configuración?:
¿Hubo reinicios o bloqueos?:
```

Son especialmente útiles:

- Capturas de pantalla.
- Fotografías de la pantalla del equipo.
- Vídeos completos del comportamiento antes y después.
- Vídeos de la actualización y del primer arranque.
- Logs del programador.
- Capturas RF o IQ cuando estén disponibles.
- La suma SHA-256 del firmware utilizado.

No publiques números de serie, claves, datos personales ni copias completas
de configuraciones privadas.

## Estado de esta RC

Los módulos Phase 2 pasan los tests host y el firmware completo compila.
Eso no constituye una garantía de recepción Phase 2 en el hardware del
DM-32/DM-32UV. La validación en radio depende del módem, de la señal
disponible y de la geometría real que entregue el equipo.

Una confirmación de Phase 2 deberá incluir varios informes reproducibles y
demostrar que la señal es realmente TDMA Phase 2, no Phase 1.

## Licencia y procedencia

Esta versión procede del fork de OpenDMR para DM-32/DM-32UV y debe utilizarse
respetando las licencias incluidas en el proyecto fuente. El código de
referencia y el historial de desarrollo se mantienen en:

https://github.com/mvisions/OpenDMR

El proyecto original OpenDMR pertenece a sus respectivos autores y
colaboradores. Esta RC no es un lanzamiento oficial de Baofeng.
