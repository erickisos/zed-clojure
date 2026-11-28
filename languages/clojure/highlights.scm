;; Literals

(num_lit) @number

[
  (char_lit)
  (str_lit)
] @string

(regex_lit) @string.regex

[
 (bool_lit)
 (nil_lit)
] @constant.builtin

(kwd_lit) @constant

;; Comments

(comment) @comment

;; S-expression (discard) comments: #_(form) discards the following form.
;; Capture the whole node so it reads visually like a regular comment,
;; including the discarded form's contents.
(dis_expr) @comment

;; (comment ...) is the idiomatic macro-based equivalent of #_: its body is
;; never evaluated, so highlight the whole call like a comment too.
(
  (list_lit
    .
    (sym_lit) @_head) @comment
  (#eq? @_head "comment")
)

;; Treat quasiquotation as operators for the purpose of highlighting.
[
 "'"
 "`"
 "~"
 "@"
 "~@"
] @operator

;; Sets: #{...}
(set_lit
    marker: "#" @operator)

;; Anonymous functions: #(...)
(anon_fn_lit
    marker: "#" @operator)

;; Reader conditionals: #?(...)
(read_cond_lit
    marker: "#?" @operator)

;; Splicing reader conditionals: #?@{...}
(splicing_read_cond_lit
    marker: "#?@" @operator)

;; Nmaespaced maps like: #:foo{...} / #::foo{...}
(ns_map_lit
    marker: "#" @operator)

;; Var Quoting: #'foo
(var_quoting_lit
    marker: "#'" @operator)

;; Symbol values: ##foo
(sym_val_lit
    marker: "##" @operator)

;; Read-time evaluation: #=(...)
(evaling_lit
    marker: "#=" @operator)

;; Tagged literals / constructors: #uuid "...", #inst "...", #foo/bar ...
(tagged_or_ctor_lit
  marker: "#" @operator)

;; Metadata: ^:private foo
(meta_lit
    marker: "^" @operator)

;; Old metadata syntax: #^:private foo
(old_meta_lit
    marker: "#^" @operator)

;; Highlight the tag itself independently from the value:
;;
;;   #uuid "..."
;;    ^^^^
;;
;;   #foo/bar {...}
;;    ^^^^^^^
;;
(tagged_or_ctor_lit
  tag: (sym_lit) @type)

(list_lit
  .
  (sym_lit) @keyword
  (#match? @keyword
    "^(do|if|let|let\\*|var|fn|fn\\*|loop|loop\\*|recur|throw|try|catch|finally|set!|new|def|quote|->|->>)$"
    ))

;; These aren't all special forms. Most are macros in clojure.core, but they
;; introduce definitions and are therefore more useful visually as keywords
;; than as ordinary function calls.
(list_lit
  .
  (sym_lit) @keyword
  (#match? @keyword
    "^(defn|defn-|defmacro|defmulti|defmethod|defprotocol|defrecord|deftype)$"))

;; Fallback for the first symbol in any list
(list_lit
  .
  (sym_lit) @function
  (#not-match? @function
      "^(comment|do|if|let|let\\*|var|fn|fn\\*|loop|loop\\*|recur|throw|try|catch|finally|set!|new|quote|def|defn|defn-|defmacro|defmulti|defmethod|defprotocol|defrecord|deftype)$"))
