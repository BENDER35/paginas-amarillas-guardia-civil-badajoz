# 📒 Páginas Amarillas de la Guardia Civil de Badajoz

Buscador de **datos de contacto** y **personas de referencia** de la Guardia Civil de Badajoz (Badajoz), con dos versiones equivalentes:

| Plataforma | Tecnología | Carpeta | Ejecutable |
|---|---|---|---|
| 🐧 **Linux** | ☕ Java 17+ (sin dependencias) | [`linux-java/`](linux-java/) | `buscador.jar` |
| 🪟 **Windows** | .NET 8 (C#) | [`windows-dotnet/`](windows-dotnet/) | `BuscadorGuardiaCivilBad.exe` (.NET es multiplataforma: la misma versión se prueba también en Linux/macOS) |

**28 contactos** consultados el **2026-12-10**: 20 servicios/oficinas y
8 personas de referencia **identificadas por su cargo**.

- 📍 **Unidad local principal:** Compañía de la Guardia Civil de Badajoz: C/ Ventura Reyes Prosper 4, 06009 Badajoz (Badajoz) — ☎ 924 205 784 · ba-cia-badajoz@guardiacivil.org
- 📍 **Otra unidad en la ciudad:** Puesto de la Guardia Civil de Badajoz: Pza. Santo Domingo 3, 06001 Badajoz (Badajoz) — ☎ 924205750 · ba-pto-badajoz@guardiacivil.org
- ☎ **062** emergencias de la Guardia Civil (24 h) · **900 101 062** información general gratuita · **112** emergencias generales

> ⚠️ **Verifica siempre el dato en la fuente antes de usarlo.** La dirección, el teléfono y el correo locales proceden del [directorio oficial de teléfonos y direcciones de las unidades de la Guardia Civil](https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/directorio-de-telefonos-y-direcciones/COMPANIA-DE-BADAJOZ/), consultado el 2026-12-10. Los canales generales proceden del [portal oficial](https://web.guardiacivil.es/es/) y de la [Sede Electrónica](https://sede.guardiacivil.gob.es/). Sin destacamento de tráfico (DESTO) ni Intervención de Armas locales publicados en el directorio consultado para esta localidad: las filas correspondientes se canalizan a través de la unidad local, del 062 y de la sede.
> Cada fila de [`datos/contactos.csv`](datos/contactos.csv) lleva su URL de origen.
>
> 👤 **Sin nombres personales inventados:** las fuentes consultadas no
> publican el nombre de los responsables de cada oficina, así que las
> «personas de referencia» se buscan **por cargo**. Si necesitas un
> nombre concreto, pídelo en Atención al Ciudadano y podrás añadirlo tú
> mismo al CSV (ver la guía).

> ℹ️ La **Guardia Civil** es un cuerpo estatal. No la confundas con la **Policía Municipal/Local de Badajoz** ni con la **Policía Nacional**: son cuerpos distintos, con otros teléfonos.

## 🌍 Documentación por idioma / Documentation by language

| Idioma | README | Guía didáctica |
|---|---|---|
| 🇪🇸 Español | [docs/README.es.md](docs/README.es.md) | [docs/guia-didactica-es.md](docs/guia-didactica-es.md) |
| 🇬🇧 English | [docs/README.en.md](docs/README.en.md) | [docs/guia-didactica-en.md](docs/guia-didactica-en.md) |
| 🇪🇸 Euskara | [docs/README.eu.md](docs/README.eu.md) | [docs/guia-didactica-eu.md](docs/guia-didactica-eu.md) |
| 🟦 Asturianu / Bable | [docs/README.ast.md](docs/README.ast.md) | [docs/guia-didactica-ast.md](docs/guia-didactica-ast.md) |

La interfaz de ambos programas también habla los cuatro idiomas:
`--idioma es|en|eu|ast` (los datos —denominaciones y cargos oficiales—
quedan en castellano).

## ⚡ Uso rápido (30 segundos)

```bash
# Linux / Java — compilar y probar (no necesita internet ni Maven)
cd linux-java && ./compilar.sh
java -jar buscador.jar --buscar ventura
java -jar buscador.jar --listar --tipo persona
java -jar buscador.jar                  # modo interactivo

# Windows / .NET — en PowerShell o CMD, dentro de windows-dotnet\
compilar-windows.bat                     # o: dotnet publish -c Release
publish\BuscadorGuardiaCivilBad.exe --buscar ventura
```

Búsqueda sin acentos ni mayúsculas: `badajoz`, `BADAJOZ` y «Badajoz»
encuentran lo mismo. Ejemplos: `--buscar ventura`, `--buscar 062`, `--buscar armas --tipo servicio`,
`--buscar jefatura --tipo persona`.

## ✅ Pruebas

```bash
./probar-todo.sh        # datos + Java + .NET (en Windows: los .bat de windows-dotnet\)
```

## 🔄 Código espejo (GitHub ⇄ GitLab)

Repositorio principal en **GitHub** (`BENDER35/paginas-amarillas-guardia-civil-badajoz`) y espejo automático **bidireccional**
en **GitLab** (`BENDER_5000/paginas-amarillas-guardia-civil-badajoz`):
GitHub→GitLab por GitHub Actions al empujar; GitLab→GitHub por el
trabajo de GitLab CI más un sondeo cada 10 minutos desde GitHub Actions.
Arquitectura, secretos y verificación: [docs/MIRROR.md](docs/MIRROR.md).

## 📦 Versión lista para descargar

Cada etiqueta `v*` publica un ZIP en GitHub Releases con el `.jar` de Java,
el `.exe` de Windows, los datos y la documentación en los cuatro idiomas.
Sin etiqueta también puedes descargar el proyecto con *Code → Download ZIP*.

## 📄 Licencia

MIT — úsalo, cópialo y modifícalo libremente. Las denominaciones oficiales
pertenecen a la Guardia Civil; este proyecto no está afiliado a la Guardia Civil ni al Ayuntamiento de Badajoz. Verifica el dato en la fuente antes de usarlo.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`probar-todo.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-guardia-civil-badajoz.cmd` / `windows/paginas-amarillas-guardia-civil-badajoz.ps1`, o el proyecto .NET: `windows-dotnet/BuscadorGuardiaCivilBad/BuscadorGuardiaCivilBad.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-guardia-civil-badajoz.ps1 --list` · `windows\paginas-amarillas-guardia-civil-badajoz.cmd` |
| Android (APK) | `android/paginas-amarillas-guardia-civil-badajoz.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-guardia-civil-badajoz.sh` | `bash termux/paginas-amarillas-guardia-civil-badajoz.sh --install` · `bash termux/paginas-amarillas-guardia-civil-badajoz.sh --list` · `bash termux/paginas-amarillas-guardia-civil-badajoz.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-guardia-civil-badajoz · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-guardia-civil-badajoz
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
