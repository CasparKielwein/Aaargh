; Shared markup helpers for all Aaargh documents (book.scm, website.scm).

; Create a discipline rank in table format
(define (disipline-rank lvl name cost action range description)
   (table :border 1 :width 50.
            (tr :bg "#cccccc" (th :colspan 3 [Lvl ,(bold lvl): ,(bold name)]))
            (tr (th [,(it cost)]) (th [,(it action)]) (th [,(it range)]))
            (tr (td :colspan 3 [,(roman description)])))
)

; Create a talent in table format, the talent is added to the index.
; Usage: (talent "Name" [text]) or (talent "Name" [text] :requires [requirements])
; Without :requires the requirements row is omitted.
; Note: in Skribilo files Guile keywords are written :key, not #:key.
(define* (talent name text :key (requires #f))
   (apply table :border 1 :width 50.
            (filter identity
               (list (tr :bg "#cfe2f3" (th [,(index name),(bold name)]))
                     (and requires
                          (tr (td [,(it [Requirements:]) ,(roman requires)])))
                     (tr (td [,(roman text)])))))
)

(define (comment text)
    (paragraph (color :bg [#ead8d2] text))
)

(define (enumeration title . txt)
  (paragraph [
    ,(frame [
      ,(bold title)
      ,(hrule)
      ,(enumerate (map item txt))])]))

(define todo-index (make-index "TODOS"))
(define (todo name txt)
  (index :index todo-index name :note txt))
