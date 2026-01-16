;; Auto-generated. Do not edit!


(when (boundp 'scene_builder::ObjDeleter)
  (if (not (find-package "SCENE_BUILDER"))
    (make-package "SCENE_BUILDER"))
  (shadow 'ObjDeleter (find-package "SCENE_BUILDER")))
(unless (find-package "SCENE_BUILDER::OBJDELETER")
  (make-package "SCENE_BUILDER::OBJDELETER"))
(unless (find-package "SCENE_BUILDER::OBJDELETERREQUEST")
  (make-package "SCENE_BUILDER::OBJDELETERREQUEST"))
(unless (find-package "SCENE_BUILDER::OBJDELETERRESPONSE")
  (make-package "SCENE_BUILDER::OBJDELETERRESPONSE"))

(in-package "ROS")





(defclass scene_builder::ObjDeleterRequest
  :super ros::object
  :slots (_name ))

(defmethod scene_builder::ObjDeleterRequest
  (:init
   (&key
    ((:name __name) "")
    )
   (send-super :init)
   (setq _name (string __name))
   self)
  (:name
   (&optional __name)
   (if __name (setq _name __name)) _name)
  (:serialization-length
   ()
   (+
    ;; string _name
    4 (length _name)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _name
       (write-long (length _name) s) (princ _name s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass scene_builder::ObjDeleterResponse
  :super ros::object
  :slots (_success ))

(defmethod scene_builder::ObjDeleterResponse
  (:init
   (&key
    ((:success __success) nil)
    )
   (send-super :init)
   (setq _success __success)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass scene_builder::ObjDeleter
  :super ros::object
  :slots ())

(setf (get scene_builder::ObjDeleter :md5sum-) "d08a3b641c2f8680fbdfb1ea2e17a3e1")
(setf (get scene_builder::ObjDeleter :datatype-) "scene_builder/ObjDeleter")
(setf (get scene_builder::ObjDeleter :request) scene_builder::ObjDeleterRequest)
(setf (get scene_builder::ObjDeleter :response) scene_builder::ObjDeleterResponse)

(defmethod scene_builder::ObjDeleterRequest
  (:response () (instance scene_builder::ObjDeleterResponse :init)))

(setf (get scene_builder::ObjDeleterRequest :md5sum-) "d08a3b641c2f8680fbdfb1ea2e17a3e1")
(setf (get scene_builder::ObjDeleterRequest :datatype-) "scene_builder/ObjDeleterRequest")
(setf (get scene_builder::ObjDeleterRequest :definition-)
      "string name
---
bool success
")

(setf (get scene_builder::ObjDeleterResponse :md5sum-) "d08a3b641c2f8680fbdfb1ea2e17a3e1")
(setf (get scene_builder::ObjDeleterResponse :datatype-) "scene_builder/ObjDeleterResponse")
(setf (get scene_builder::ObjDeleterResponse :definition-)
      "string name
---
bool success
")



(provide :scene_builder/ObjDeleter "d08a3b641c2f8680fbdfb1ea2e17a3e1")


