; Document outline for WLangage — shows in Zed's symbol panel

(procedure_declaration
  name: (procedure_name) @name) @item

(function_declaration
  name: (function_name) @name) @item

(class_declaration
  name: (class_name) @name) @item

(constructor_declaration) @item

(variable_declaration
  (scope_modifier) @_mod
  name: (identifier) @name
  (#match? @_mod "^[Gg][Ll][Oo][Bb][Aa][Ll]$")) @item
