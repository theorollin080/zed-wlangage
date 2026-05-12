; Indentation rules for WLangage
; Indent after block-opening keywords

(if_statement
  "ALORS" @indent
  "THEN" @indent)

(for_statement
  "POUR" @indent
  "FOR" @indent)

(for_each_statement) @indent

(while_statement
  "TANTQUE" @indent
  "WHILE" @indent)

(do_while_statement
  "FAIRE" @indent
  "DO" @indent)

(switch_statement
  "SELON" @indent
  "SWITCH" @indent)

(case_clause ":" @indent)
(other_case_clause ":" @indent)

(procedure_declaration) @indent
(function_declaration) @indent
(class_declaration) @indent
(constructor_declaration) @indent
(destructor_declaration) @indent
(try_statement) @indent

; Dedent at FIN / END
(
  [
    "FIN" "END"
    "fin" "end"
  ] @outdent
)

; Dedent at SINON / ELSE / ELSE IF / SINON SI
(
  [
    "SINON" "ELSE"
    "sinon" "else"
  ] @outdent.bi
)
