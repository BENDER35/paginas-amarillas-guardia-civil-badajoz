# Teaching guide — Yellow Pages of the Guardia Civil of Badajoz

> Who it is for: anyone who can use a computer and wants to understand,
> step by step, how a simple search program works in two languages
> (Java for Linux and C#/.NET for Windows) sharing the **same data**.
> You do not need to know programming for chapters 1–3.

## 1. The problem, in plain language

"I need the Arms Intervention Office phone number", "where is the
Guardia Civil post?" or "I want to file a report". The solution is not
to memorise 28 contacts: it is to store them in a table (a CSV) and
write a program that reads it and answers questions. That is exactly
this project: a search tool for the **Yellow Pages of the Guardia
Civil of Badajoz**.

An important nuance: the **Guardia Civil** is a state force
(territorial posts, traffic, firearms, reports). The **Badajoz Local
Police** and the **National Police** are different forces. This program
searches only the first one. In Badajoz there are three local
references:

- the **barracks** in C/ Ventura Reyes Prosper 4 (territorial post),
- the **Guardia Civil post (post)**, at C/ Ventura Reyes Prosper 4,
- the **Arms Intervention Office**, at C/ Ventura Reyes Prosper 4 according to the Town Council.

And two numbers that cover almost everything: **062** (Guardia Civil
emergencies, 24 hours) and **900 101 062** (free general information).

## 2. The data: a table with 10 columns

`datos/contactos.csv` is plain text, `;` separated (because addresses
contain commas). Each line is a contact:

```
id;tipo;nombre;cargo_area;telefono;email;direccion;horario;notas;fuente
S02;servicio;Puesto de la Guardia Civil de Badajoz;Puesto territorial;924205750;ba-pto-badajoz@guardiacivil.org;Pza. Santo Domingo 3|06001 Badajoz (Badajoz);;Datos del directorio oficial de teléfonos y direcciones de las unidades de la Guardia Civil (unidad PUESTO-DE-BADAJOZ), consultado el 2026-12-10. Emergencias: 062;https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/directorio-de-telefonos-y-direcciones/PUESTO-DE-BADAJOZ/
```

- `tipo` = `servicio` (20 offices/services: barracks, post, arms,
  citizen services, 062, 112, e-office…) or `persona` (8 reference people).
- The last column, `fuente`, is the URL the data came from. A datum
  without a source expires silently; with a source, you can always check it.
- An empty field means two `;` in a row. Careful: if a `;` is missing,
  every column of that row shifts — and the validator will tell you.

**Reference people are listed by role, on purpose.** The public sources
consulted give each office's address and phones, but they do **not
publish the name** of the person in charge. Inventing a name would
create false data that could waste the time of someone who needs help.
That is why rows `P01`–`P08` say, for example, "Head of the Traffic
Detachment" with its phone number, and the data validator checks that
no `persona` row invents a name. If an official source one day
publishes a name, add it as a new row (`P09`) with role, phone and source URL.

**Sources for this table** (checked 2026-12-10; every row carries its own):
the [Guardia Civil page at web.guardiacivil.es](https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/directorio-de-telefonos-y-direcciones/COMPANIA-DE-BADAJOZ/)
(Arms Intervention Office at C/ Ventura Reyes Prosper 4, phone 924205784; Citizen
Services Office 900101062; Detachment at C/ Ventura Reyes Prosper 4,
924205784), the [official units directory](https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/directorio-de-telefonos-y-direcciones/COMPANIA-DE-BADAJOZ/)
(post Badajoz: C/ Ventura Reyes Prosper 4, 924205784,
ba-cia-badajoz@guardiacivil.org), the official
[contact page](https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/)
(062 around the clock; free 900101062) and
[directorio oficial de la Guardia Civil](https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/directorio-de-telefonos-y-direcciones/COMPANIA-DE-BADAJOZ/)
(the C/ Ventura Reyes Prosper 4 barracks, 06009, with no local phone published).

**Exercise 1.** Open the CSV in a text editor, change a phone number to
a fictitious one, save and run the search tool: it will find the change
*without recompiling anything*. That is the advantage of separating data
and program.

## 3. The search idea: normalisation

Searching "badajoz" must find "Badajoz", and "trafico" must find
"Tráfico". So, before comparing, both programs lowercase the text and
strip its accents (*normalisation*):

- Java: `Normalizer` + removing `\p{Mn}` marks (see `Buscador.java`).
- C#: `Normalize(FormD)` + discarding `NonSpacingMark` (see `Buscador.cs`).

The search is "AND": if you type `intervencion armas`, the card must
contain both words. One word is enough in most cases.

**Exercise 2.** Try in both programs: `ventura`, `VENTURA`, `Ventura`,
and compare. Then try `xyzzy`: no results and exit code 2.

## 4. Project map (2 programs, 1 table)

```
datos/contactos.csv            ← the ONLY data source (28 rows)
datos/contactos.json           ← derived from the CSV (do not edit by hand)
herramientas/generar-json.py   ← regenerates the JSON from the CSV
herramientas/validar-datos.py  ← checks the CSV (sources, ids, people…)
linux-java/                    ← Java version (Linux): src/, compilar.sh, probar.sh
windows-dotnet/                ← .NET version (Windows): .csproj, .bat, probar.sh
probar-todo.sh                 ← full battery: data + Java + .NET
docs/                          ← README and guides in es/en/eu/ast + MIRROR.md
```

## 5. Java version (Linux)

No Maven, no internet: you only need JDK 17 or newer.

```bash
cd linux-java
./compilar.sh                                   # creates buscador.jar
java -jar buscador.jar --buscar ventura
java -jar buscador.jar --listar --tipo persona
java -jar buscador.jar --buscar trafico --idioma en
java -jar buscador.jar                          # interactive mode
./probar.sh                                     # automated tests
```

Inside there are four classes: `Contacto` (one row, a *record*),
`Datos` (reads the CSV looking for `../datos/contactos.csv` and similar
paths), `Buscador` (normalises and filters) and `Idioma` (es/en/eu/ast
texts), plus `Main` (dispatches `--buscar`, `--listar`, `--exportar`,
`--idioma`, `--datos`, `--tipo`).

## 6. .NET version (Windows)

You need the .NET 8 SDK (from [dotnet.microsoft.com](https://dotnet.microsoft.com/download)).
In PowerShell or CMD, inside `windows-dotnet\`:

```bat
compilar-windows.bat          :: publishes publish\BuscadorGuardiaCivilBad.exe
publish\BuscadorGuardiaCivilBad.exe --buscar ventura
publish\BuscadorGuardiaCivilBad.exe --listar --tipo persona
probar-windows.bat            :: automated tests
```

It is the same idea as Java, class by class (`Contacto`, `Datos`,
`Buscador`, `Idioma`, `Program`, `Pruebas`). .NET is cross-platform, so
this version can also be tried on Linux and macOS with `dotnet run`.

## 7. Tests: what is checked and how

From the project root:

```bash
./probar-todo.sh
```

This battery checks: the CSV (≥24 rows, unique ids, official sources on
every row, people without invented names, JSON in sync), the Java
version and the .NET version with the same cases (`ventura` finds the
post S02, accent-free `trafico` finds person P03, search by phone
924205784 and 924205784, type filter, the four interface languages,
CSV export and exit codes 0/1/2). If anything fails, the script exits
with code 1 and prints `FALLO`: fix the datum or the code and re-run
until you see `TODAS LAS PRUEBAS PASAN ✅`.

## 8. Suggested exercises

1. Add a `P09` row with a real role and check that the validator only
   accepts it with a source and the "no publicado" note.
2. Search `062`: how many cards come up? Explain why services that are
   not the 062 phone also appear (hint: every column is searched,
   including the notes).
3. Export the people to a CSV (`--exportar personas.csv --tipo persona`)
   and open it in a spreadsheet. Which column contains the `;`?

## 9. Common problems

| Symptom | Likely cause | Fix |
|---|---|---|
| "No se encuentra contactos.csv" | You run far from the root and the jar did not find it | Run from the root or pass `--datos ../datos/contactos.csv` |
| "trafico" finds nothing | Query with extra characters, e.g. `tráfico,` | Drop the punctuation: search is by separate words |
| A row looks "shifted" | A `;` is missing in the CSV (empty fields = `;;`) | Run `validar-datos.py`: it flags the row and its field count |
| "command not found: java/dotnet" | JDK or .NET SDK missing | Install Java 17+ or the .NET 8 SDK and reopen the terminal |
| Exit code 2 | No results for that search | Try fewer words or `--listar` |

## 10. GitHub ⇄ GitLab mirror and downloads

The code lives on GitHub (`BENDER35/paginas-amarillas-guardia-civil-badajoz`)
and is mirrored automatically to GitLab (`BENDER_5000/…`): a commit on
one side appears on the other with nothing to touch by hand. Details
(architecture, secrets and how it was verified) are in
[MIRROR.md](MIRROR.md). Every `v*` tag also publishes a release ZIP with
the jar, the exe, the data and these guides; and the project ZIP can be
downloaded without compiling anything.

---
*Data checked on 2026-12-10 at web.guardiacivil.es, at the official Guardia Civil
directory and portal (web.guardiacivil.es / sede.guardiacivil.gob.es) and
at directorio oficial de la Guardia Civil (directorio oficial de unidades). Independent project, not
affiliated with the Guardia Civil or official Guardia Civil directory.*
