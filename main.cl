#!/usr/bin/env -S sbcl --script
(load "./utils.cl")

(defvar __s 320)
(defconstant IMAGE_WIDTH __s)
(defconstant IMAGE_HEIGHT __s)

; (defconstant IMAGE_WIDTH  256)
; (defconstant IMAGE_HEIGHT  256)

(defconstant IMAGE_WIDTH_2 (/ IMAGE_WIDTH 2))
(defconstant IMAGE_HEIGHT_2 (/ IMAGE_HEIGHT 2))

(defconstant CAM (mk-vec3 0 0 -3))

(defun sdf-circle (i j r x y)
  (- (sqrt (+ (expt (- i x) 2) (expt (- j y) 2))) r))

(defun compute-pixel (i j)
  (let ((p
          (mk-vec3 (/ i (- IMAGE_WIDTH 1)) (/ j (- IMAGE_HEIGHT 1)) 0)))
       (if (> 0 (sdf-circle i j 50 IMAGE_WIDTH_2 IMAGE_HEIGHT_2))  ZERO ONE)))

(defun render ()
  (progn
    (format t "P3~%~d ~d~%255~%" IMAGE_WIDTH IMAGE_HEIGHT)
    (labels
        ((render-pixel (j i)
           (progn
             (format *error-output* "~C(~d/~d)" #\Return j IMAGE_HEIGHT)
             (when (< j IMAGE_HEIGHT)
               (if (< i IMAGE_WIDTH)
                   (progn
                     (color-write (compute-pixel i j))
                     (render-pixel j (+ i 1)))
                   (render-pixel (+ j 1) 0))))))
      (render-pixel 0 0))
    (format *error-output* "~CDone         ~%" #\Return)))

(render)
