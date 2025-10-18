(defconstant +precision+ 'double-float)

(defclass vec3 ()
  ((e
     :accessor vec3-e
     :initarg :e)))

(defun mk-vec3 (x y z)
  (make-instance 'vec3 :e (map 'list (lambda (v) (coerce v +precision+)) (list x y z))))

(defconstant _1os3 (/ 1 (sqrt 3)))

(defconstant UNIT (mk-vec3 _1os3 _1os3 _1os3))
(defconstant ZERO (mk-vec3 0 0 0))
(defconstant ONE (mk-vec3 1 1 1))
(defconstant UP (mk-vec3 0 1 0))
(defconstant DOWN (mk-vec3 0 -1 0))
(defconstant LEFT (mk-vec3 -1 0 0))
(defconstant RIGHT (mk-vec3 1 0 0))
(defconstant FORWARD (mk-vec3 0 0 1))
(defconstant BACKWARD (mk-vec3 0 0 -1))

(defmethod vec3-x ((object vec3)) (first (vec3-e object)))
(defmethod vec3-y ((object vec3)) (second (vec3-e object)))
(defmethod vec3-z ((object vec3)) (third (vec3-e object)))

(defmethod s-vec3-mul (s (o vec3))
  (mk-vec3 (* s (vec3-x o)) (* s (vec3-y o)) (* s (vec3-z o))))

(defmethod s-vec3-div (s (o vec3))
  (s-vec3-mul (/ 1 s) o))

(defmethod vec3-s-mul ((o vec3) s)
  (s-vec3-mul s o))

(defmethod vec3-s-div ((o vec3) s)
  (s-vec3-div s o))

(defmethod vec3-neg ((object vec3)) (s-vec3-mul -1 object))

(defmethod vec3-sqlength ((object vec3))
  (+
    (expt (vec3-x object) 2)
    (expt (vec3-y object) 2)
    (expt (vec3-z object) 2)))

(defmethod vec3-length ((object vec3))
  (sqrt (vec3-sqlength object)))

(defmethod vec3-unit ((object vec3))
  (vec3-s-div object (vec3-length object)))

(defmethod vec3-add ((o1 vec3) (o2 vec3))
  (mk-vec3 (+ (vec3-x o1) (vec3-x o2))
           (+ (vec3-y o1) (vec3-y o2))
           (+ (vec3-z o1) (vec3-z o2))))

(defmethod vec3-dot ((o1 vec3) (o2 vec3))
  (+ (* (vec3-x o1) (vec3-x o2))
     (* (vec3-y o1) (vec3-y o2))
     (* (vec3-z o1) (vec3-z o2))))

#|
| | i j k |
| | a b c |
| | d e f |
| < bf - ce , cd - af, ae - bd >
|#
(defmethod vec3-cross ((o1 vec3) (o2 vec3))
  (let (
        (a (vec3-x o1))
        (b (vec3-y o1))
        (c (vec3-z o1))
        (d (vec3-x o2))
        (e (vec3-y o2))
        (f (vec3-z o2)))

    (mk-vec3
      (- (* b f) (* c e))
      (- (* c d) (* a f))
      (- (* a e) (* b d)))))

(defmethod vec3-sub ((o1 vec3) (o2 vec3))
  (vec3-add o1 (vec3-neg o2)))

(defmethod vec3-string ((o vec3))
    (format nil "<~d, ~d, ~d>" (vec3-x o) (vec3-y o) (vec3-z o)))

(defmethod vec3-equal? ((o1 vec3) (o2 vec3))
  (and
    (= (vec3-x o1) (vec3-x o2))
    (= (vec3-y o1) (vec3-y o2))
    (= (vec3-z o1) (vec3-z o2))))

;; Color Class
(defmethod color-write ((_o vec3))
  (let ((o (s-vec3-mul 255 _o)))
    (format t "~d ~d ~d~%" (floor (vec3-x o )) (floor (vec3-y o )) (floor (vec3-z o)))))

;; tools
(defmacro dbg (expr)
  `(let ((val ,expr))
     (format t "~a = ~a~%" ',expr val)
     val))

(defmacro time-it (&body body)
  `(let ((start (get-internal-real-time)))
     (prog1 (progn ,@body)
       (format t "Elapsed: ~a ms~%"
               (/ (- (get-internal-real-time) start)
                  internal-time-units-per-second)))))
