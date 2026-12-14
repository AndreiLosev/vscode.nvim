;extends
;;
;; PHP highlight tweaks for VS Code Dark+ (loaded via vim.treesitter.query.set in init).

"use" @keyword (#set! priority 200)

[
  "return"
  "exit"
  "yield"
] @keyword (#set! priority 200)

"yield from" @keyword (#set! priority 200)

(namespace_name
  (name) @php.namespace
  (#set! priority 200))

(relative_name
  "namespace" @module.builtin
  (#set! priority 200))

(object_creation_expression
  [
    (name) @type
    (qualified_name
      (name) @type)
    (relative_name
      (name) @type)
  ]
  (#set! priority 200))