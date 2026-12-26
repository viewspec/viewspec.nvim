#include "../../tree-sitter-common/indentation.h"

void *tree_sitter_viewlayout_external_scanner_create(void) { return indentation_create(); }

void tree_sitter_viewlayout_external_scanner_destroy(void *payload) { indentation_destroy(payload); }

unsigned tree_sitter_viewlayout_external_scanner_serialize(void *payload, char *buffer) {
  return indentation_serialize(payload, buffer);
}

void tree_sitter_viewlayout_external_scanner_deserialize(void *payload, const char *buffer,
                                                   unsigned length) {
  indentation_deserialize(payload, buffer, length);
}

bool tree_sitter_viewlayout_external_scanner_scan(void *payload, TSLexer *lexer,
                                            const bool *valid_symbols) {
  return indentation_scan(payload, lexer, valid_symbols);
}
