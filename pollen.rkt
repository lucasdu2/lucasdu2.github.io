#lang racket/base

(require pollen/decode pollen/misc/tutorial txexpr)
(require pollen/tag)
(require pollen/unstable/pygments)
(require pollen/pagetree)
(provide (all-defined-out))
(provide highlight)
(provide root)

;; treat <details>/<summary> as block tags so decode-paragraphs
;; doesn't wrap <summary> in a <p> (it must be <details>' first child)
(module setup racket/base
  (require pollen/setup)
  (provide (all-defined-out))
  (define block-tags (append '(details summary) default-block-tags)))

;; footnotes ref: https://thenotepad.org/posts/pollen-footnotes-approach.html
(define (root . elements)
  `(,@(txexpr `root
              empty
              (decode-elements
               elements
               ;; NOTE: This is the location of the problem that was causing
               ;; indentation issues in code highlight blocks. There is
               ;; currently a small patch to fix it in my local Pollen package.
               #:txexpr-elements-proc decode-paragraphs
               #:string-proc (compose1 smart-quotes smart-dashes)))))

(define email "lzdu ∊ cs [dot] cornell [dot] edu")

;; tags for primary page
(define title (default-tag-function 'h1))
(define section (default-tag-function 'h2))
(define small-section (default-tag-function 'h3))
(define (image source alt-text ht) `(img ((src ,source)(alt ,alt-text)(height ,ht))))
(define (portrait source alt-text) `(img ((src ,source)(alt ,alt-text)(class "portrait"))))
(define link-block (default-tag-function 'div #:class "link-block"))

;; tags for post index page
(define (post-item p-date url text) `(tr ((class "post-item")) (td (a ((href ,url)(class "post-link")) ,text)) (td ,p-date)))
(define post-list (default-tag-function 'table #:class "post-table"))

;; tags for generic item-description tables
(define id-table (default-tag-function 'table #:class "id-table"))
(define (item-description item description) `(tr (td (table (tr (td ,item)) (tr (td ,description))))))

;; general tags and functions
(define items (default-tag-function 'ul))
(define item (default-tag-function 'li))
(define (link url text) `(a ((href ,url)(target "_blank")(rel "noopener noreferrer")) ,text))
(define divider '(hr))
(define callout (default-tag-function 'div #:class "callout"))

;; collapsible hide/reveal block (pure HTML via <details>/<summary>)
;; usage: ◊reveal["Summary text"]{Hidden content...}
(define (reveal summary-text . content)
  `(details ((class "reveal")) (summary ,summary-text) (div ((class "reveal-body")) ,@content)))
