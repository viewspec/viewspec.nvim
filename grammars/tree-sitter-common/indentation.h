#include <string.h>

#include "tree_sitter/alloc.h"
#include "tree_sitter/parser.h"

/** The order matches `externals` in the grammars. */
enum TokenType { NEWLINE, INDENT, DEDENT, ERROR_SENTINEL };

#define MAX_DEPTH 256

typedef struct {
  uint32_t depth;
  uint16_t indents[MAX_DEPTH];
} Scanner;

static inline void *indentation_create(void) { return ts_calloc(1, sizeof(Scanner)); }

static inline void indentation_destroy(void *payload) { ts_free(payload); }

static inline unsigned indentation_serialize(void *payload, char *buffer) {
  Scanner *scanner = payload;
  unsigned size = scanner->depth * sizeof(uint16_t);
  memcpy(buffer, scanner->indents, size);
  return size;
}

static inline void indentation_deserialize(void *payload, const char *buffer, unsigned length) {
  Scanner *scanner = payload;
  scanner->depth = length / sizeof(uint16_t);
  if (length > 0) {
    memcpy(scanner->indents, buffer, length);
  }
}

/** Ends a line, or opens or closes the lines nested in it. No token contains any text. */
static inline bool indentation_scan(void *payload, TSLexer *lexer, const bool *valid_symbols) {
  Scanner *scanner = payload;
  lexer->mark_end(lexer);

  bool is_line_end = false;
  uint16_t indent = 0;
  while (true) {
    if (lexer->eof(lexer)) {
      is_line_end = true;
      indent = 0;
      break;
    }
    if (lexer->lookahead == '\n') {
      is_line_end = true;
      indent = 0;
    } else if (lexer->lookahead == ' ' || lexer->lookahead == '\t') {
      indent += indent < UINT16_MAX;
    } else if (lexer->lookahead != '\r') {
      break;
    }
    lexer->advance(lexer, true);
  }
  if (!is_line_end) {
    return false;
  }

  uint16_t current = scanner->depth == 0 ? 0 : scanner->indents[scanner->depth - 1];
  bool is_recovering = valid_symbols[ERROR_SENTINEL];
  if (valid_symbols[INDENT] && !is_recovering && indent > current && scanner->depth < MAX_DEPTH) {
    scanner->indents[scanner->depth] = indent;
    scanner->depth += 1;
    lexer->result_symbol = INDENT;
    return true;
  }
  if (valid_symbols[DEDENT] && indent < current) {
    scanner->depth -= 1;
    lexer->result_symbol = DEDENT;
    return true;
  }
  if (valid_symbols[NEWLINE] && !is_recovering) {
    lexer->result_symbol = NEWLINE;
    return true;
  }
  return false;
}
