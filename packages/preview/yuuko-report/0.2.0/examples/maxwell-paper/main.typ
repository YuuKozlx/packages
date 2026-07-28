#import "../../lib.typ": report
#import "config.typ": paper
#import "components.typ": paper-title

#show: report.with(..paper)

#paper-title(
  paper.title,
  author: [Yuuko],
  affiliation: [yuuko-report 排版示例],
)

#include "sections/00-abstract.typ"
#include "sections/01-introduction.typ"
#include "sections/02-maxwell-equations.typ"
#include "sections/03-continuity.typ"
#include "sections/04-wave-equations.typ"
#include "sections/05-plane-wave-energy.typ"
#include "sections/06-conclusion.typ"
#include "sections/07-references.typ"
