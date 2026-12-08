# Com col·laborar

Gràcies per donar un cop de mà al Gimnàs Popular Vila de Gràcia. Aquesta guia val per a tots els repos de l'org.

## El circuit

1. **Tria o obre una issue.** Si comences, mira les que tenen l'etiqueta `bona-primera-tasca`. Si el canvi és de més d'una tarda, obre primer una issue i en parlem.
2. **Fes un fork del repo** (botó *Fork* a dalt a la dreta) i, dins del teu fork, una branca `nom/tema`, per exemple `marta/plantilla-carrusel`. Una branca, un tema.
3. **Obre un pull request** del teu fork cap a `main` del repo de l'org, encara que sigui un esborrany (*draft*). Omple la plantilla.
4. **Espera el CI.** La primera vegada, algú de manteniment l'ha d'aprovar perquè s'executi. Si alguna comprovació surt en vermell, obre'n el detall: diu què cal arreglar i a quina línia.
5. **Revisió.** Algú de l'equip `manteniment` el revisarà. Respon els comentaris i, quan tot estigui resolt i aprovat, el fusionarà.

## Qui pot fer què

| Equip | Pot |
|---|---|
| `manteniment` | Revisar, fusionar a `main` i publicar versions (tags `v*`). |
| `col·laboracio` | Obrir i gestionar issues, posar etiquetes i proposar canvis amb PRs des d'un fork. |

Només `manteniment` pot fusionar. Encara que GitHub ho permetés, a `main` no s'hi fa mai push directe: tot entra per pull request, amb el CI en verd i revisat per l'altra persona de manteniment.

## Normes

- **Commits, issues i PRs en català.** Frases curtes en imperatiu: «Afegeix plantilla de carrusel».
- **PRs petits.** Si un PR no es pot revisar en quinze minuts, segurament són dos PRs.
- **Secrets fora del codi.** Només hi va el `.env.example`, amb les variables buides. Si se n'escapa un, avisa de seguida: s'ha de rotar.
- **Res de dades personals.** Ni socis, ni telèfons, ni fotos o vídeos de ningú sense el seu permís.
- **Finals de línia LF.** Cada repo té un `.gitattributes` que ho força. Si treballes a Windows, deixa que Git ho converteixi.

## Què comprova el CI

| Comprovació | Què mira |
|---|---|
| Workflows | Que els fitxers de GitHub Actions siguin correctes (actionlint). |
| Scripts | Errors habituals als `.sh` (shellcheck). |
| Fitxers | Finals de línia, permisos d'execució, JSON vàlid, cap `.env`, cap fitxer de més de 10 MB. |
| Python | Estil i errors (ruff) i proves (pytest), on n'hi hagi. |
| Específiques | Cada repo en té de pròpies: renders de plantilles a `agents`, imatge Docker a `gpg-bot`, `docker-compose` a `infra`. |

Per passar-ho en local abans de pujar:

```bash
uvx ruff check . && uvx ruff format --check .
shellcheck $(git ls-files '*.sh')
```

## Bots

- **Etiquetes:** els PRs s'etiqueten sols segons els fitxers que toquen.
- **Dependabot:** proposa actualitzacions de dependències cada dilluns. Es revisen com qualsevol PR.
- **Benvinguda:** qui obre la seva primera issue o PR rep un missatge amb aquesta guia.
- **Inactius:** les issues i PRs sense moviment en 60 dies es marquen `inactiva` i es tanquen 14 dies després. L'etiqueta `fixada` ho evita.

## Dubtes

Pregunta a la mateixa issue o PR. No hi ha preguntes tontes.
