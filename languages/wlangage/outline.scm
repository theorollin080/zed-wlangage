; Document outline for WLangage — shows in Zed's symbol panel

; Procedures
(procedure_declaration
  name: (identifier) @name) @item

; Functions
(function_declaration
  name: (identifier) @name) @item

; Classes
(class_declaration
  name: (identifier) @name) @item

; Constructors
(constructor_declaration) @item

; Global variables
(variable_declaration
  (scope_modifier) @_mod
  name: (identifier) @name
  (#match? @_mod "^[Gg][Ll][Oo][Bb][Aa][Ll]$")) @item
