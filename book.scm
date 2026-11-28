(use-modules (skribilo package web-book2)
             (skribilo index)
             (skribilo table))

(include "macros.scm")

(make-index (default-index))
(document :title [Aaargh!]
    (include "Aaargh.scm")
    (include "Mechanics.scm")
    (include "CharacterCreation.scm")
    (include "Ancestries.scm")
    (include "Backgrounds.scm")
    (include "Classes.scm")
    (include "Skills.scm")
    (include "Talents.scm")
    (include "Items.scm")
    (include "Optional.scm")

    (chapter :title [Table of Content][
        ,(toc :chapter #t :section #t :subsection #f)
    ])
    (chapter :title [Index]
        (the-index (default-index))
    )
    (chapter :title [TODO]
        (the-index todo-index)
    )
)
