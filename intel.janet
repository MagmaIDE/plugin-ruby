# Pure-Janet JetBrains-style language intelligence for ruby.

(def- ruby-keywords ["BEGIN" "END" "alias" "and" "begin" "break" "case" "class" "def" "defined?" "do" "else" "elsif" "end" "ensure" "false" "for" "if" "in" "module" "next" "nil" "not" "or" "redo" "rescue" "retry" "return" "self" "super" "then" "true" "undef" "unless" "until" "when" "while" "yield" "require" "require_relative" "attr_reader" "attr_writer" "attr_accessor"])
(def- ruby-stdlib ["puts" "p" "print" "each" "map" "select" "reject" "reduce" "freeze" "raise" "Struct.new"])
(def- ruby-symbol-rules [["def " "function"] ["class " "class"] ["module " "module"]])
(def- ruby-import-prefixes ["require " "require_relative "])

(lang-intel/define "ruby"
  {:keywords ruby-keywords
    :completions (janet-intel/context-completions "ruby" ruby-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "ruby" buf path text ruby-symbol-rules ruby-import-prefixes))
    :hover (janet-intel/hover-with-ast "ruby")
    :inspections [(janet-intel/todo-inspection "ruby")
                  (janet-intel/trailing-ws-inspection "ruby")]
    :intentions [(janet-intel/flip-eq-intention "ruby")
                 (janet-intel/doc-comment-intention "ruby" "#")]})
