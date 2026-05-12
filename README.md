# WLangage pour Zed

Extension Zed pour le **WLangage** de PCSOFT (WinDev, WebDev, WinDev Mobile).

## Fonctionnalités

- **Coloration syntaxique** — mots-clés FR/EN, types, chaînes, nombres, commentaires, fonctions builtin
- **Indentation automatique** — après `SI ALORS`, `POUR`, `TANTQUE`, `PROCÉDURE`, `CLASSE`…
- **Correspondance de brackets** — `()`, `[]`, `{}`
- **Plan du document** — liste des procédures, fonctions et classes dans le panneau symboles
- **Snippets** — raccourcis pour les structures courantes (`si`, `pour`, `fonc`, `classe`, `essaie`…)
- **Extensions de fichiers** — `.wl`, `.src`, `.wfm`, `.wdd`, `.wdp`, `.wdr`, `.wds`, `.wdw`
- **Commentaires** — `//` et `/* */`

## Mots-clés supportés

L'extension supporte les deux syntaxes **française et anglaise**, insensible à la casse :

| Français | Anglais |
|---|---|
| `SI … ALORS … SINON … FIN` | `IF … THEN … ELSE … END` |
| `POUR i = 1 À 10` | `FOR i = 1 TO 10` |
| `TANTQUE … FIN` | `WHILE … END` |
| `SELON … CAS … AUTRE CAS … FIN` | `SWITCH … CASE … OTHER CASE … END` |
| `PROCÉDURE … FIN` | `PROCEDURE … END` |
| `FONCTION … RETOUR … FIN` | `FUNCTION … RETURN … END` |
| `CLASSE … HÉRITE … FIN` | `CLASS … INHERITS … END` |
| `ESSAIE … EN CAS D'ERREUR … FIN ESSAIE` | `TRY … CATCH … END TRY` |

## Types supportés

`ENTIER` / `INT`, `RÉEL` / `REAL`, `CHAÎNE` / `STRING`, `BOOLÉEN` / `BOOLEAN`,
`DATE`, `HEURE` / `TIME`, `DATEHEURE` / `DATETIME`, `DURÉE` / `DURATION`,
`MONÉTAIRE` / `CURRENCY`, `TABLEAU` / `ARRAY`, `OBJET` / `OBJECT`, `VARIANT`,
`BUFFER`, `XML`, `JSON`, `IMAGE`, `UUID`…

## Snippets disponibles

| Préfixe | Description |
|---|---|
| `si` | SI … ALORS … FIN |
| `sison` | SI … ALORS … SINON … FIN |
| `pour` | POUR i = 1 À n … FIN |
| `pourtout` | POUR TOUT … DE … FIN |
| `tantque` | TANTQUE … FIN |
| `selon` | SELON … CAS … AUTRE CAS … FIN |
| `proc` | PROCÉDURE … FIN |
| `fonc` | FONCTION … RETOUR … FIN |
| `classe` | CLASSE … CONSTRUCTEUR … FIN |
| `essaie` | ESSAIE … EN CAS D'ERREUR … FIN ESSAIE |
| `vars` | Variable CHAÎNE locale |
| `vari` | Variable ENTIER locale |
| `varb` | Variable BOOLÉEN locale |
| `varr` | Variable RÉEL locale |
| `vart` | Variable TABLEAU locale |
| `hlit` | HLit() |
| `hlprem` | Parcours HF Classic (HLitPremier / HLitSuivant) |
| `hreq` | HExécuteRequêteSQL avec gestion d'erreur |

## Installation

### Développement local

1. **Compiler le grammar Tree-sitter :**

```bash
cd grammars/tree-sitter-wlangage
npm install
npm run generate   # génère src/parser.c
```

2. **Installer tree-sitter-cli** (si besoin) :

```bash
npm install -g tree-sitter-cli
```

3. **Charger l'extension dans Zed :**

   - Ouvrir Zed
   - `Cmd/Ctrl+Shift+P` → "zed: install dev extension"
   - Sélectionner le dossier `zed-wlangage/`

### Publication (Zed Extensions Marketplace)

1. Publier le grammar sur GitHub : `https://github.com/theorollin/tree-sitter-wlangage`
2. Mettre à jour `extension.toml` avec le bon `commit` SHA
3. Soumettre via `zed: publish extension`

## Structure du projet

```
zed-wlangage/
├── extension.toml                          # Manifeste de l'extension
├── languages/
│   └── wlangage/
│       ├── config.toml                     # Configuration du langage
│       ├── highlights.scm                  # Coloration syntaxique
│       ├── brackets.scm                    # Correspondance de brackets
│       ├── indents.scm                     # Règles d'indentation
│       └── outline.scm                     # Plan du document
├── snippets/
│   └── wlangage.json                       # Snippets de code
├── grammars/
│   └── tree-sitter-wlangage/
│       ├── grammar.js                      # Grammaire Tree-sitter
│       ├── package.json
│       └── test/corpus/                    # Tests de la grammaire
└── example/
    └── exemple.wl                          # Exemple de code WLangage
```

## Licence

MIT
