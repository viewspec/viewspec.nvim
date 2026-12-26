["screen" "summary"] @keyword

(element_name) @type.builtin
(attribute_name) @property
"=" @operator
(value) @constant.builtin
(string) @string

(attribute
  value: (value) @number
  (#match? @number "^[0-9]"))
