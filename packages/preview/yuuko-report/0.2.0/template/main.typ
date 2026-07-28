#import "@preview/yuuko-report:0.2.0": book
#import "config.typ": document

#show: book.with(..document)

#include "content/frontmatter/preface.typ"
#include "content/chapters/01-overview.typ"
#include "content/chapters/02-layouts.typ"
#include "content/chapters/03-writing.typ"
#include "content/chapters/04-environments.typ"
#include "content/backmatter/appendix.typ"
