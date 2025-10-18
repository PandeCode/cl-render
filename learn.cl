(defvar x 10)
(defparameter *x* 20)

(defun fn () x)
(defun fn* () *x*)

(let ((*x* 5))
  (assert (= (fn*) 5)))

(let ((x 5))
  (assert (= (fn) 20)))
