#!/usr/bin/env -S sbcl --script
(load "./utils.cl")

(print (color-write ONE))
(print (vec3-string ONE))
(print (vec3-string (vec3-add ONE ONE)))
(print (vec3-string (vec3-sub (s-vec3-mul 5 ONE) ONE)))
(print (vec3-string (vec3-neg ONE)))
(print (vec3-string ZERO))
(format t "~%~d = ~d~%" (vec3-length UNIT) 1)
(format t "~%~d = ~d~%" (vec3-length ONE) (sqrt 3))
(format t "~%~s = ~s~%"
       (vec3-string (vec3-cross UP LEFT))
       (vec3-string FORWARD))
