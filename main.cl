#!/usr/bin/env -S sbcl --script
(load "./utils.cl")
(load "./sdfs.cl")

(defconstant IMAGE_WIDTH 256)
(defconstant IMAGE_HEIGHT 256)

(defconstant +camera+ (mk-vec3 0 0 -3))
(defconstant +iterations+ 90)
(defconstant +max-distance+ 100.0)
(defconstant +min-distance+ 0.01)
(defconstant +fov+ 1.0)
(defconstant +ground-shift+ 0.9)
(defconstant +damping+ 0.5)
(defconstant +background+ (mk-color 135 206 235)) ;; sky-blue

(defun scene-map (pos)
  (opUnion
    (+ +ground-shift+ (vec3-y pos))
    (opUnion
      ; (let
      ;     ((q (vec3-s-sub (vec3-fract pos) 0.5)))
          ;
      ;   (sdBox q (mk-vec3-s 0.1)))
      (opUnion
           (smin (sdSphere pos UP 1)(sdSphere pos RIGHT 1) .2)
           ; (sdSphere pos DOWN 1)
           (sdSphere pos LEFT 1)))))

(defun compute-pixel (i j)
  (let* (
         (u (/ (- (* i 2) IMAGE_WIDTH) IMAGE_HEIGHT))
         (v (/ (- (* (- IMAGE_HEIGHT j) 2) IMAGE_HEIGHT) IMAGE_HEIGHT))
         (raydir (vec3-norm (mk-vec3 (* +fov+ u) (* +fov+ v) 1))))
    (labels ((march (i td)
               (let* (
                      (p (vec3-add +camera+ (vec3-s-mul raydir td)))
                      (d (scene-map p)))
                 (if (or (= i 0)
                         (< d +min-distance+))
                     (mk-vec3-s (* +damping+ td))
                     (if (> td +max-distance+) +background+ (march (- i 1) (+ td d)))))))
      (march +iterations+ 0))))

(defun render (stream)
  (progn
    (format stream "P3~%~d ~d~%255~%" IMAGE_WIDTH IMAGE_HEIGHT)
    (labels
        ((render-pixel (j i)
           (progn
             (format *error-output* "~C(~d/~d)" #\Return j IMAGE_HEIGHT)
             (when (< j IMAGE_HEIGHT)
               (if (< i IMAGE_WIDTH)
                   (progn
                     (let ((o (s-vec3-mul 255 (compute-pixel i j))))
                       (format stream "~d ~d ~d~%" (floor (vec3-x o)) (floor (vec3-y o)) (floor (vec3-z o))))
                     (render-pixel j (+ i 1)))
                   (render-pixel (+ j 1) 0))))))
      (render-pixel 0 0))
    (format *error-output* "~CDone         ~%" #\Return)))

(with-open-file (str "./main.ppm"
                     :direction :output
                     :if-exists :supersede
                     :if-does-not-exist :create)
  (time-it (render str)))
