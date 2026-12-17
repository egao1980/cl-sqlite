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
