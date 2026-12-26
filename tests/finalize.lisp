(defpackage #:sqlite-tests/finalize
  (:use #:cl #:rove))

(in-package #:sqlite-tests/finalize)

(defun disconnect-ok-p (db)
  (handler-case (progn (sqlite:disconnect db) t)
    (sqlite:sqlite-error () nil)))

(deftest disconnect-after-multi-statement-error
  (let ((db (sqlite:connect ":memory:")))
    (ok (signals (sqlite:prepare-statement db "SELECT 1; SELECT 2")
                 'sqlite:sqlite-error))
    (ok (disconnect-ok-p db))))

(deftest disconnect-after-statement
  (let ((db (sqlite:connect ":memory:")))
    (sqlite:prepare-statement db "SELECT 1")
    (ok (disconnect-ok-p db))))

(deftest evict-at-capacity
  ;; ABCL's internal run time can exceed MOST-POSITIVE-FIXNUM.
  (let* ((evicted nil)
         (cache (make-instance 'sqlite.cache:mru-cache :cache-size 1
                                                       :destructor (lambda (object) (push object evicted)))))
    (sqlite.cache:put-to-cache cache :first 1)
    (sqlite.cache:put-to-cache cache :second 2)
    (ok (equal '(1) evicted))
    (ok (eql 2 (sqlite.cache:get-from-cache cache :second)))))
