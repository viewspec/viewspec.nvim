[
  "screen"
  "uses"
  "form"
  "field"
  "label"
  "type"
  "validation"
  "state"
  "shared"
  "resource"
  "show"
  "disable"
  "when"
  "action"
  "input"
  "output"
  "success"
  "exception"
  "message"
] @keyword

(rule_name) @keyword

(step_name) @function

[
  "in"
  "is"
  "not"
  "each"
  "item"
  "like"
  "the"
  "at"
  "samples"
  "or"
  "opens"
  "closes"
  "becomes"
  "optional"
  "list"
  "of"
] @keyword

(event) @keyword
(condition) @constant.builtin
(type_name) @type
(value_type) @type.builtin
(field_type) @constant.builtin

(action_reference) @function
(action name: (identifier) @function)
(field name: (identifier) @property)
(property name: (identifier) @property)
(reference name: (identifier) @property)
(rule argument: (identifier) @property)
(step argument: (identifier) @property)
(show value: (identifier) @property)
(disable value: (identifier) @property)
(when value: (identifier) @property)
(case name: (identifier) @constant)

":" @operator
(number) @number
(string) @string

(description) @comment
(description (string) @string)
