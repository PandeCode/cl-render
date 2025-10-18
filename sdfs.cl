(defmethod sdSphere ((ray vec3) (pos vec3) r)
  (- (vec3-length (vec3-sub ray pos)) r))

(defmethod sdBox ((p vec3) (b vec3))
  (let ((q (vec3-sub (vec3-abs p) b)))
    (+ (vec3-length (vec3-max q ZERO))
       (min (max (vec3-x q) (vec3-y q) (vec3-z q)) 0.0))))

(defun smin (a b k)
  (let ((h (/ (max (- k (abs (- a b))) 0.0) k)))
    (- (min a b ) (/ (* h h h k) 6.0))))

(defmethod vec3-fract ((object vec3))
  (vec3-map object (lambda (v) (mod v 1.0))))

(defun opSub (d1 d2)
  (max (* -1.0 d1) d2))

(defmacro opIntersect (&rest args)
  `(max ,@args))
(defmacro opUnion (&rest args)
  `(min ,@args))
