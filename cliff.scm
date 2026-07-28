(require "helix/editor.scm")
(require "helix/misc.scm")
(require "helix/static.scm")
(require "helix/treesitter.scm")
(require-builtin helix/core/text as text.)

(provide cliff-fold
         cliff-unfold
         cliff-toggle
         cliff-unfold-all)


;; folds are saved on the document as hidden char ranges
;; the editor hides the range

(define (cliff-doc-id)
  (editor->doc-id (editor-focus)))

;; char index of the primary cursor
(define (cliff-cursor-char)
  (range-head (selection->primary-range (current-selection-object))))

;; (start-line . end-line) that a node covers
(define (cliff-node-line-span node text)
  (cons (text.rope-byte->line text (tsnode-start-byte node))
        (text.rope-byte->line text (tsnode-end-byte node))))

;; find the node which has the cursor on the openenign or closing bracket
(define (cliff-foldable-node)
  (define tree (document->tree (cliff-doc-id)))
  (and tree
       (let* ([text (editor->text (cliff-doc-id))]
              [cursor-line (text.rope-char->line text (cliff-cursor-char))]
              [byte (text.rope-char->byte text (cliff-cursor-char))])
         (let loop ([node (tsnode-named-descendant-byte-range (tstree->root tree) byte byte)])
           (if (not node)
               #f
               (let ([span (cliff-node-line-span node text)])
                 (if (and (> (cdr span) (car span))
                          (or (= cursor-line (car span)) ; cursor on opening line
                              (= cursor-line (cdr span)))) ; cursor on closing line
                     node
                     (loop (tsnode-parent node)))))))))

;; starting char of a fold which starts at line
(define (cliff-fold-start-on-line text line)
  (let loop ([fs (folds)])
    (cond
      [(null? fs) #f]
      [(= line (text.rope-char->line text (car (car fs)))) (car (car fs))]
      [else (loop (cdr fs))])))

;;@doc
;; Fold the node at the cursor
(define (cliff-fold)
  (define node (cliff-foldable-node))
  (if node
      (let* ([text (editor->text (cliff-doc-id))]
             [span (cliff-node-line-span node text)])
        (fold-lines! (car span) (cdr span))
        (set-status! (string-append "cliff: folded (" (number->string (fold-count)) " total)")))
      (set-status! "cliff: nothing foldable at cursor")))

;;@doc
;; Unfold the fold at the cursor's line
(define (cliff-unfold)
  (define text (editor->text (cliff-doc-id)))
  (define start (cliff-fold-start-on-line text (text.rope-char->line text (cliff-cursor-char))))
  (if start
      (unfold-at-char! start)
      (set-status! "cliff: no fold on this line")))

;;@doc
;; Fold the node at the cursor, or unfold if the cursor's line already heads a fold
(define (cliff-toggle)
  (define text (editor->text (cliff-doc-id)))
  (if (cliff-fold-start-on-line text (text.rope-char->line text (cliff-cursor-char)))
      (cliff-unfold)
      (cliff-fold)))

;;@doc
;; Remove every fold in the current document
(define (cliff-unfold-all)
  (unfold-all!)
  (set-status! "cliff: all folds cleared"))
