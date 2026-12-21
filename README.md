# qbAPI

[English](#english) · [Italiano](#italiano)

## English

qbAPI is a static library for communicating with qbrobotics and NMMI devices
over a serial port. It provides functions for reading and setting qbSoftHand 2
Research synergies and for accessing NMMI IMU, ADC, encoder, and SD card data.

### Build on Windows

Install GNU Make and MinGW-w64. Make sure `make`, `gcc`, `g++`, and `ar`
are on your `PATH`. Run the following command from the repository root.

```powershell
make
```

The static library is written to `lib_win/libqbmove_comm.a`.

### Build on Linux

Install GNU Make, GCC/G++, and Binutils. Run the following command from the repository root.

```bash
make
```

The static library is written to `lib_unix/libqbmove_comm.a`.

### Use the library

Add `src/` to your compiler's include path. Include
`qbmove_communications.h` for serial communication and Research commands.
Include `cp_communications.h` for NMMI functions. Compile C files with
`gcc` and link with `g++`, placing the static library after the object
files that use it. Use the library built for your platform and architecture.

### Read Research synergies

Save this example as `read_synergies.c` in the repository root. It opens
the selected port at 2,000,000 baud and reads the two synergies once.
Set the baud rate in the example to match your device if it differs.

```c
#include "qbmove_communications.h"
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv)
{
    if (argc != 3) {
        fprintf(stderr, "Usage: %s <serial-port> <device-id>\n", argv[0]);
        return EXIT_FAILURE;
    }

    char *end;
    long id = strtol(argv[2], &end, 10);
    if (end == argv[2] || *end != '\0' || id < 1 || id > 255) {
        fputs("Device ID must be an integer from 1 to 255.\n", stderr);
        return EXIT_FAILURE;
    }

    comm_settings settings;
    if (openRS485Baud(&settings, argv[1], 2000000) < 0) {
        fprintf(stderr, "Could not open %s.\n", argv[1]);
        return EXIT_FAILURE;
    }

    short synergies[2];
    int status = commGetSynergies(&settings, (int)id, synergies);
    closeRS485(&settings);

    if (status < 0) {
        fputs("Could not read synergies.\n", stderr);
        return EXIT_FAILURE;
    }
    printf("S1=%hd S2=%hd\n", synergies[0], synergies[1]);
    return EXIT_SUCCESS;
}
```

Replace `COM11` or `/dev/ttyUSB0` with your serial port and `1` with
the device ID. On Linux, your user needs permission to open the serial port.

**Windows**

```powershell
gcc -Isrc -c read_synergies.c -o read_synergies.o
g++ -o read_synergies.exe read_synergies.o lib_win/libqbmove_comm.a
.\read_synergies.exe COM11 1
```

**Linux**

```bash
gcc -Isrc -c read_synergies.c -o read_synergies.o
g++ -o read_synergies read_synergies.o lib_unix/libqbmove_comm.a
./read_synergies /dev/ttyUSB0 1
```

### Licenses

See [LICENSE.txt](LICENSE.txt) and [LICENSE-NMMI.txt](LICENSE-NMMI.txt).

## Italiano

qbAPI è una libreria statica per comunicare con dispositivi qbrobotics e NMMI
tramite porta seriale. Espone funzioni per leggere e impostare le sinergie
della qbSoftHand 2 Research e accedere ai dati di IMU, ADC, encoder e scheda SD
dei dispositivi NMMI.

### Compilazione su Windows

Installa GNU Make e MinGW-w64. Verifica che `make`, `gcc`, `g++` e `ar`
siano nel `PATH`. Esegui il comando dalla radice del repository.

```powershell
make
```

La libreria statica viene generata in `lib_win/libqbmove_comm.a`.

### Compilazione su Linux

Installa GNU Make, GCC/G++ e Binutils. Esegui il comando dalla radice del repository.

```bash
make
```

La libreria statica viene generata in `lib_unix/libqbmove_comm.a`.

### Uso della libreria

Aggiungi `src/` al percorso di ricerca degli header del compilatore.
Includi `qbmove_communications.h` per la comunicazione seriale e i comandi
Research. Includi `cp_communications.h` per le funzioni NMMI. Compila i
file C con `gcc` e usa `g++` per il linking. Passa la libreria statica dopo
i file oggetto che la usano. Usa la libreria compilata per la tua piattaforma
e architettura.

### Esempio di lettura delle sinergie Research

Salva [il codice dell'esempio](#read-research-synergies) come
`read_synergies.c` nella radice del repository. L'esempio apre la porta a
2.000.000 baud e legge una volta le due sinergie. Imposta nel codice il
baud rate del tuo dispositivo se è diverso.

Sostituisci `COM11` o `/dev/ttyUSB0` con la tua porta seriale e `1` con
l'ID del dispositivo. Su Linux, il tuo utente deve avere accesso alla porta
seriale.

**Windows**

```powershell
gcc -Isrc -c read_synergies.c -o read_synergies.o
g++ -o read_synergies.exe read_synergies.o lib_win/libqbmove_comm.a
.\read_synergies.exe COM11 1
```

**Linux**

```bash
gcc -Isrc -c read_synergies.c -o read_synergies.o
g++ -o read_synergies read_synergies.o lib_unix/libqbmove_comm.a
./read_synergies /dev/ttyUSB0 1
```

### Licenze

Vedi [LICENSE.txt](LICENSE.txt) e [LICENSE-NMMI.txt](LICENSE-NMMI.txt).
