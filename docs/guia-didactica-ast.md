# Guía didáctica — Páxines Marielles de la Guardia Civil de Badajoz

> Pa quién ye: pa quien sabe usar un ordenador y quier entender, pasu
> a pasu, cómo funciona un programa buscador senciellu escritu en dos
> llinguaxes (Java pa Linux y C#/.NET pa Windows) colos **mesmos
> datos**. Nun necesitas saber programar pa siguir los capítulos 1–3.

## 1. El problema, en llinguaxe llanu

«Necesito'l teléfonu de la Intervención d'Armes», «ónde ta'l
Destacamentu de Tráficu?» o «quiero poner una denuncia». La solución
nun ye memorizar 28 contautos: ye guardarlos nuna tabla (un CSV) y
escribir un programa que la lea y responda entrugues. Eso ye
exactamente esti proyectu: un buscador de les **Páxines Marielles de
la Guardia Civil de Badajoz**.

Fixate nesti matiz importante: la **Guardia Civil** ye un cuerpu
estatal (puestos territoriales, tráficu, armes, denuncies). La
**Policía Municipal de Badajoz** y la **Policía Nacional** son otros
cuerpos. Esti programa busca solo'l primeru. En Badajoz hai tres
referencies llocales:

- el **cuartel** de la C/ Ventura Reyes Prosper 4 (puestu territorial),
- el **Destacamentu de Tráficu (puestu)**, en C/ Ventura Reyes Prosper 4,
- la **Intervención d'Armes**, en C/ Ventura Reyes Prosper 4 según el Conceyu.

Y dos teléfonos que lo cubren cuasi too: el **062** (emerxencies de la
Guardia Civil, 24 hores) y el **900 101 062** (información xeneral
gratuita).

## 2. Los datos: una tabla con 10 columnes

`datos/contactos.csv` ye testu planu, separador `;` (puntu y coma,
porque les direiciones lleven comes). Cada llinia ye un contautu:

```
id;tipo;nombre;cargo_area;telefono;email;direccion;horario;notas;fuente
S02;servicio;Puesto de la Guardia Civil de Badajoz;Puesto territorial;924205750;ba-pto-badajoz@guardiacivil.org;Pza. Santo Domingo 3|06001 Badajoz (Badajoz);;Datos del directorio oficial de teléfonos y direcciones de las unidades de la Guardia Civil (unidad PUESTO-DE-BADAJOZ), consultado el 2026-12-10. Emergencias: 062;https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/directorio-de-telefonos-y-direcciones/PUESTO-DE-BADAJOZ/
```

- `tipo` = `servicio` (20 oficines/servicios: cuartel, puestu, armes,
  atención a la ciudadanía, 062, 112, sede electrónica…) o `persona`
  (8 persones de referencia).
- La última columna, `fuente`, ye la URL de onde salió'l datu. Un datu
  ensin fonte caduca en silenciú; con fonte, siempre se puede comprobar.
- Si un campu ta vacíu, queden dos `;;` siguíos. Cuidáu: si falta un
  `;`, toles columnes d'esa fila desplazense y el validador dítelo.

**Les persones de referencia van pol cargu, y ye a propósitu.** Les
fontes públiques consultaes dan la direición y los teléfonos de cada
oficina, pero **nun espublizen el nome** de quien la dirixe. Inventar
un nome sería crear un datu falsu que puede facer perder el tiempu a
alguien que necesita ayuda. Por eso les files `P01`–`P08` dicen, por
exemplu, «Responsable del Destacamentu de Tráficu» col so teléfonu, y
el validador de datos comprueba que nenguna fila de tipu `persona`
inventa un nome. Si un día una fonte oficial espubliza un nome,
añade-ylo como fila nueva (`P09`) col so cargu, el so teléfonu y la
URL de la fonte.

**Fontes d'esta tabla** (consultaes el 2026-12-10, cada fila lleva la
suya): la ficha de la [Guardia Civil en web.guardiacivil.es](https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/directorio-de-telefonos-y-direcciones/COMPANIA-DE-BADAJOZ/)
(Intervención d'Armes en C/ Ventura Reyes Prosper 4, teléfonu 924 205 784; Oficina
d'Atención a la Ciudadanía 900 101 062; Destacamentu en C/ Ventura Reyes Prosper 7
posterior, 924 205 784), el [direutoriu oficial d'unidaes](https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/directorio-de-telefonos-y-direcciones/COMPANIA-DE-BADAJOZ/)
(puestu Badajoz: C/ Ventura Reyes Prosper 4, 924205784,
ba-cia-badajoz@guardiacivil.org), la páxina oficial de
[contautu](https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/)
(062 les 24 hores; 900 101 062 gratuitu) y
[directorio oficial de la Guardia Civil](https://web.guardiacivil.es/es/colaboracion/atencionciudadano_1/directorio-de-telefonos-y-direcciones/COMPANIA-DE-BADAJOZ/)
(el cuartel de la C/ Ventura Reyes Prosper 4, 06009, ensin teléfonu llocal
espublizáu).

**Exerciciu 1.** Abri'l CSV con un editor de testu, cambia un teléfonu
ficticiu, guarda y executa'l buscador: va atopar el cambiu *ensin
recompilar nada*. Esa ye la ventaxa de dixebrar datos y programa.

## 3. La idea del buscador: normalizar

Buscar «badajoz» debe atopar a «Badajoz», y «trafico» debe atopar a
«Tráfico». Por eso, enantes de comparar, dambos programes convierten
el testu a minúscules y quíten-y los acentos (*normalización*):

- Java: `Normalizer` + quitar les marques `\p{Mn}` (vesu `Buscador.java`).
- C#: `Normalize(FormD)` + refugiar `NonSpacingMark` (vesu `Buscador.cs`).

La busqueda ye «AND»: si escribes `intervencion armas`, la ficha debe
contener les dos pallabres. Con una pallabra basta na mayoría de los casos.

**Exerciciu 2.** Prueba en dambos programes: `ventura`, `VENTURA`,
`Ventura` y compara. Lluego prueba `xyzzy`: nengún resultáu y códigu
de salida 2.

## 4. Mapa del proyectu (2 programes, 1 tabla)

```
datos/contactos.csv            ← la ÚNICA fonte de datos (28 files)
datos/contactos.json           ← deriváu del CSV (nun editar a mano)
herramientas/generar-json.py   ← rexenera'l JSON dende'l CSV
herramientas/validar-datos.py  ← comprueba'l CSV (fontes, ids, persones…)
linux-java/                    ← versión Java (Linux): src/, compilar.sh, probar.sh
windows-dotnet/                ← versión .NET (Windows): .csproj, .bat, probar.sh
probar-todo.sh                 ← batería completa: datos + Java + .NET
docs/                          ← README y guíes nos 4 idiomes (es/en/eu/ast) + MIRROR.md
```

## 5. Versión Java (Linux)

Ensin Maven nin internet: solo fae falta un JDK 17 o superior.

```bash
cd linux-java
./compilar.sh                                   # crea buscador.jar
java -jar buscador.jar --buscar ventura
java -jar buscador.jar --listar --tipo persona
java -jar buscador.jar --buscar trafico --idioma en
java -jar buscador.jar                          # mou interactivu
./probar.sh                                     # pruebes automátiques
```

Dientro hai cuatro clases: `Contacto` (una fila, ye un *record*),
`Datos` (lle'l CSV buscando `../datos/contactos.csv` y rutes
parecies), `Buscador` (normaliza y filtra) e `Idioma` (testos
es/en/eu/ast), más `Main` (reparta les opciones `--buscar`,
`--listar`, `--exportar`, `--idioma`, `--datos`, `--tipo`).

## 6. Versión .NET (Windows)

Fae falta'l SDK de .NET 8 (en [dotnet.microsoft.com](https://dotnet.microsoft.com/download)).
En PowerShell o CMD, dientro de `windows-dotnet\`:

```bat
compilar-windows.bat          :: espubliza y dexa publish\BuscadorGuardiaCivilBad.exe
publish\BuscadorGuardiaCivilBad.exe --buscar ventura
publish\BuscadorGuardiaCivilBad.exe --listar --tipo persona
probar-windows.bat            :: pruebes automátiques
```

Ye la mesma idea que en Java, clase por clase (`Contacto`, `Datos`,
`Buscador`, `Idioma`, `Program`, `Pruebas`). .NET ye multiplataforma,
asina que esta versión tamién puede probase en Linux y macOS con `dotnet run`.

## 7. Pruebes: qué se verifica y cómo

Dende la raíz del proyectu:

```bash
./probar-todo.sh
```

Esa batería comprueba: el CSV (≥24 files, ids únicos, fontes
oficiales en toles files, persones ensin nome inventáu, JSON
sincronizáu), la versión Java y la versión .NET colos mesmos casos
(`ventura` atopa'l puestu S02, `trafico` ensin acentu atopa a la
persona P03, busqueda por teléfonu 924205784 y 924205784, filtru por
tipu, les cuatro interfaces d'idioma, esportación a CSV y códigos de
salida 0/1/2). Si daqué falla, el script sal con códigu 1 y marca
`FALLO`: corrixe'l datu o'l códigu y vuelve a probar hasta ver
`TODAS LAS PRUEBAS PASAN ✅`.

## 8. Exercicios propuestos

1. Añade una fila `P09` con un cargu real y comprueba que'l validador
   solo l'acepta si lleva fonte y la coletilla «no publicado» nes notes.
2. Busca `062`: ¿cuántes fiches salen? Esplica por qué salen tamién
   servicios que nun son el teléfonu 062 (pista: búscase en *toles*
   columnes, incluyíes les notes).
3. Esporta les persones a un CSV (`--exportar personas.csv --tipo persona`)
   y ábrelo nuna fueya de cálculu. ¿En qué columna ta'l `;`?

## 9. Problemes frecuentes

| Síntoma | Causa probable | Solución |
|---|---|---|
| «No se encuentra contactos.csv» | Executas lloñe de la raíz y el jar nun lu atopó | Executa dende la raíz o pasa `--datos ../datos/contactos.csv` |
| «trafico» nun atopa nada | Consulta con carauteres de más, p. ex. `tráfico,` | Quita la puntuación: la busqueda ye por pallabres sueltes |
| Una fila sal «desplazada» | Falta un `;` nel CSV (campos vacíos = `;;`) | Executa `validar-datos.py`: marca la fila y el númberu de campos |
| «comando no encontrado: java/dotnet» | Falta'l JDK o'l SDK de .NET | Instala Java 17+ o'l SDK de .NET 8 y reabre la terminal |
| Códigu de salida 2 | Ensin resultaos pa esa busqueda | Prueba con menos pallabres o con `--listar` |

## 10. Espeyu GitHub ⇄ GitLab y descargues

El códigu vive en GitHub (`BENDER35/paginas-amarillas-guardia-civil-badajoz`)
y espéyase automáticamente a GitLab (`BENDER_5000/…`): un commit nun
llau apaez nel otru ensin tocar nada a mano. Los detalles
(arquiteutura, secretos y cómo se verificó) tán en
[MIRROR.md](MIRROR.md). Cada etiqueta `v*` espubliza amás un ZIP de
release col jar, l'exe, los datos y estes guíes; y el ZIP del
proyectu puede descargase ensin compilar nada.

---
*Datos consultaos el 2026-12-10 en web.guardiacivil.es, nel direutoriu y portal
oficiales de la Guardia Civil (web.guardiacivil.es /
sede.guardiacivil.gob.es) y en directorio oficial de la Guardia Civil (directorio oficial de unidades).
Proyectu independiente, ensin afiliación cola Guardia Civil nin col
directoriu oficial de la Guardia Civil.*
