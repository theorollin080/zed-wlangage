; ─── Declaration names (dedicated node types, always highest priority) ────────
(function_name) @function
(procedure_name) @function
(class_name) @type

; ─── Keywords ────────────────────────────────────────────────────────────────

; Control flow
[
  (if_statement)
  (elseif_clause)
  (else_clause)
] @keyword.conditional

; Loops
[
  (for_statement)
  (for_each_statement)
  (while_statement)
  (do_while_statement)
] @keyword.repeat

; Switch/case
[
  (switch_statement)
  (case_clause)
  (other_case_clause)
] @keyword.conditional

; Function/procedure keywords
(procedure_declaration) @keyword.function
(function_declaration) @keyword.function
(constructor_declaration) @keyword.function
(destructor_declaration) @keyword.function

; Class
(class_declaration) @keyword.type
(access_modifier) @keyword.modifier

; Return/Break/Continue
(return_statement) @keyword.return
(break_statement) @keyword.return
(continue_statement) @keyword.return

; Try/catch/throw
(try_statement) @keyword.exception
(throw_statement) @keyword.exception

; New
(new_expression) @keyword.operator

; Scope modifiers
(scope_modifier) @keyword.modifier

; Variable declaration type annotation
(variable_declaration) @keyword

; ─── Types ───────────────────────────────────────────────────────────────────
(primitive_type) @type.builtin
(array_type) @type.builtin
(class_type) @type

; ─── Literals ────────────────────────────────────────────────────────────────
(string_literal) @string
(escape_sequence) @string.escape
(integer_literal) @number
(real_literal) @number.float
(boolean_literal) @constant.builtin
(null_literal) @constant.builtin
(date_literal) @string.special
(duration_literal) @string.special

; ─── Identifiers ─────────────────────────────────────────────────────────────
(function_call
  function: (identifier) @function.call)
(function_call
  function: (member_access
    property: (identifier) @function.method.call))

(member_access
  property: (identifier) @property)

(parameter
  name: (identifier) @variable.parameter)

(class_member
  (variable_declaration
    name: (identifier) @variable.member))

(identifier) @variable

; ─── Operators ───────────────────────────────────────────────────────────────
[
  "+" "-" "*" "/" "%" "^" "&"
  "=" "<>" "!=" "<" ">" "<=" ">="
  "+=" "-=" "*=" "/=" "%=" "&=" "|="
  "?" ":"
  "&&" "||" "!"
] @operator

; ─── Punctuation ─────────────────────────────────────────────────────────────
["(" ")"] @punctuation.bracket
["[" "]"] @punctuation.bracket
["," "."] @punctuation.delimiter

; ─── Comments ─────────────────────────────────────────────────────────────────
(comment) @comment
(block_comment) @comment.block

; ─── WLangage Builtins ───────────────────────────────────────────────────────
((identifier) @function.builtin
  (#match? @function.builtin
    "^(Gauche|Droite|Milieu|Longueur|Majuscule|Minuscule|SuppEspace|ChaîneVersEntier|EntierVersTexte|Left|Right|Mid|Len|Upper|Lower|Trim|StringToInt|IntToString|Format|NumériqueVersTexte|TexeVersNumérique|Concat|Remplace|PosChaine|MotOccurrence|ChargeFichier)$"))

((identifier) @function.builtin
  (#match? @function.builtin
    "^(Abs|Arrondi|Ent|Frac|Max|Min|Mod|Puissance|RacineCarrée|Sin|Cos|Tan|Log|Exp|Aléatoire|AléatoireEntre|Round|Truncate|Sqrt|Pow|Rand)$"))

((identifier) @function.builtin
  (#match? @function.builtin
    "^(DateDuJour|HeureSystème|DateHeureSystème|DateVersChaine|ChaîneVersDate|DateDiff|DateAjoute|HeureDiff|HeureAjoute|Now|Today|Date|Time|DateToString|StringToDate)$"))

((identifier) @function.builtin
  (#match? @function.builtin
    "^(Info|Erreur|Avertissement|Confirme|Saisie|ToastAffiche|OuvreURL|MessageBox|InputBox|Error|Warning|Confirm|Input|Trace|OpenURL|Toast)$"))

((identifier) @function.builtin
  (#match? @function.builtin
    "^(fOuvre|fFerme|fLit|fEcrit|fSupprime|fExiste|fListeFichier|fCopie|fDéplace|fRenomme|fTaille|fRépertoire|fCréeDir|fSuppDir|fOpen|fClose|fRead|fWrite|fDelete|fExists|fCopy|fMove|fRename|fSize|fDir|fMkDir|fRmDir)$"))

((identifier) @function.builtin
  (#match? @function.builtin
    "^(HLit|HEcrit|HSupprime|HRecherche|HLitPremier|HLitSuivant|HLitDernier|HLitPrécédent|HCherchePremier|HChercheSuivant|HNbEnr|HTransactionDébut|HTransactionFin|HTransactionAnnule|HRead|HWrite|HDelete|HSearch|HReadFirst|HReadNext|HReadLast|HReadPrevious|HSearchFirst|HSearchNext|HNbRec|HTransactionStart|HTransactionEnd|HTransactionCancel|HExécuteRequête|HExécuteRequêteSQL|HExecuteQuery|HExecuteQuerySQL)$"))

((identifier) @function.builtin
  (#match? @function.builtin
    "^(TableauAjoute|TableauSupprime|TableauTrie|TableauRecherche|TableauVide|TableauNbEléments|ArrayAdd|ArrayDelete|ArraySort|ArraySearch|ArrayEmpty|ArrayCount)$"))

((identifier) @function.builtin
  (#match? @function.builtin
    "^(ThreadCrée|ThreadDémarre|ThreadArrête|ThreadEtat|ThreadExiste|SémaphoreCrée|SémaphoreBloque|SémaphoreDébloque|ThreadCreate|ThreadStart|ThreadStop|ThreadState|ThreadExists|SemaphoreCreate|SemaphoreLock|SemaphoreUnlock)$"))
