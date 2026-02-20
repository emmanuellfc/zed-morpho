; Comments
(comment) @comment
(line_comment) @comment
(block_comment) @comment

; Keywords
[
  "class"
  "else"
  "for"
  "in"
  "fn"
  "if"
  "print"
  "return"
  "var"
  "while"
  "do"
  "break"
  "continue"
  "import"
  "as"
  "try"
  "catch"
  "with"
  "is"
] @keyword

; Operators
[
  "+"
  "-"
  "*"
  "/"
  "^"
  "="
  "!"
  "=="
  "!="
  "<"
  ">"
  "<="
  ">="
  "and"
  "or"
  "@"
  ".."
  "..."
  "&&"
  "||"
  "+="
  "-="
  "*="
  "/="
  "?"
  ":"
] @operator

; Punctuations
[
  "{"
  "}"
  "("
  ")"
  "["
  "]"
  ","
  "."
  ";"
] @punctuation

; Literals
(string) @string
(escape_sequence) @escape
(integer) @number
(float) @number
(imaginary) @number
(boolean) @boolean
(nil) @constant.builtin

(self) @variable.special
(super) @variable.special

(symbol) @symbol

; Types
(type) @type

; Function / method declaration
(function_definition
  name: (identifier) @function)

(function_expression
  name: (identifier) @function)

(method_declaration
  name: (identifier) @function.method)

; Function/Method call
(call_expression
  (primary_expression (identifier) @function.call) . "(")

(call_expression
  (member_expression
    (identifier) @function.method.call .))

; Class declaration
(class_declaration
  name: (identifier) @type)

(class_declaration
  "is"
  (identifier) @type)

(class_declaration
  "with"
  (identifier) @type)

; Member access
(member_expression
  (identifier) @property .)

; Variables
(identifier) @variable
