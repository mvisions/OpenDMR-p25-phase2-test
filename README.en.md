# OpenDMR P25 Phase 2 - TEST VERSION

Experimental firmware for the Baofeng DM-32/DM-32UV.

> **IMPORTANT WARNING**
>
> This is unofficial, experimental and unsupported software. It is provided
> **without any warranty**. The authors and contributors are not responsible
> for bricked radios, loss of calibration, channels, configuration, data,
> audio, hardware damage or any other problem caused by or occurring after
> installation.
>
> Install it only if you accept all risks. Do not use it for emergency or
> critical communications.

## Before installing

1. Confirm that your radio is a compatible Baofeng DM-32/DM-32UV.
2. Read the programmer and recovery instructions for your exact model.
3. Make a complete backup of the original firmware.
4. Back up channels, zones, contacts, calibration and CPS settings.
5. Store the backups outside the radio and verify that they can be restored.
6. Use a sufficiently charged battery and do not interrupt power, the cable
   or the writing process.
7. Do not update somebody else's radio without explicit permission.

Use only the update procedure and tools compatible with your model. This
repository does not replace the manufacturer's or programmer's instructions.

## Firmware

For the normal DM-32UV package procedure, use:

```text
firmware/opendmr_BFUV32.bin
```

The raw binary without the package header is also included:

```text
firmware/opendmr.bin
```

Verify the SHA-256 checksum before installation:

```text
47c1f68cf02032a61acb289bfcb9fe661cc42a21d32cfd9da62a3b4196001f46  firmware/opendmr_BFUV32.bin
8451212a30b187b94ec489c31cbaed5e981994803a89801c0e3464f0fd9a9733  firmware/opendmr.bin
```

Version: `v0.10.2-p25-phase2-rc1`

## What was implemented

This release contains an experimental, isolated P25 Phase 2 receive
architecture:

- TDMA band-plan tracking through `IDEN_UP_TDMA`.
- ISCH decoding with Golay correction.
- Superframe synchronization.
- Differential H-DQPSK support prepared.
- Subframe extraction and slot-type classification.
- Separation of voice, MAC, PTT, END, IDLE and signaling.
- Group grants and grant updates.
- Per-slot and talkgroup TDMA call state.
- Network Status Broadcast parsing.
- Network identity and PN44 seed handling.
- PN44 scrambling/descrambling.
- Parameterized trellis decoding.
- Reed-Solomon adapter for six-bit symbols.
- Table-driven deinterleaving.
- Configurable MAC pipeline:

```text
dibits -> PN44 descramble -> deinterleave -> trellis
       -> Reed-Solomon symbols -> MAC packing
```

The exact Phase 2 geometry has not been guessed. It must be confirmed with a
valid capture or specification before hardware RF integration is claimed.

## Functions that must remain protected

Testing must verify that these still work:

- FM broadcast and conventional FM.
- DMR.
- P25 Phase 1.
- P25 Phase 1 Trunking.
- Existing transmission.
- Stored channels, zones and configuration.

P25 Phase 2 transmission is not enabled.

## Reporting results

Open an issue and include, when possible:

```text
Radio model:
Firmware version:
Test date:
Country/city:
Mode: FM / DMR / P25 Phase 1 / P25 Trunk / P25 Phase 2
Frequency:
NAC:
WACN:
System ID:
Talkgroup:
Result:
Does FM still work?:
Does DMR still work?:
Does P25 Phase 1 still work?:
Were channels or settings lost?:
Were there resets or lockups?:
```

Screenshots, radio videos, update videos, programmer logs, RF/IQ captures
and the firmware SHA-256 are especially useful. Do not publish serial
numbers, keys, personal data or private configuration backups.

## Current status

The Phase 2 modules pass host tests and the complete firmware builds.
That is not a guarantee of Phase 2 reception on DM-32/DM-32UV hardware.
Several reproducible reports must confirm that a signal is actually TDMA
Phase 2, not Phase 1, before the feature can be declared hardware-complete.

## License and origin

This firmware comes from the OpenDMR DM-32/DM-32UV fork and must be used
according to the licenses included in the source project:

https://github.com/mvisions/OpenDMR

This is not an official Baofeng release.
