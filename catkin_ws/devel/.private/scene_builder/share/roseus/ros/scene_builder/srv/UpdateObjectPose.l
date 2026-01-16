;; Auto-generated. Do not edit!


(when (boundp 'scene_builder::UpdateObjectPose)
  (if (not (find-package "SCENE_BUILDER"))
    (make-package "SCENE_BUILDER"))
  (shadow 'UpdateObjectPose (find-package "SCENE_BUILDER")))
(unless (find-package "SCENE_BUILDER::UPDATEOBJECTPOSE")
  (make-package "SCENE_BUILDER::UPDATEOBJECTPOSE"))
(unless (find-package "SCENE_BUILDER::UPDATEOBJECTPOSEREQUEST")
  (make-package "SCENE_BUILDER::UPDATEOBJECTPOSEREQUEST"))
(unless (find-package "SCENE_BUILDER::UPDATEOBJECTPOSERESPONSE")
  (make-package "SCENE_BUILDER::UPDATEOBJECTPOSERESPONSE"))

(in-package "ROS")

(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))




(defclass scene_builder::UpdateObjectPoseRequest
  :super ros::object
  :slots (_object_name _object_pose ))

(defmethod scene_builder::UpdateObjectPoseRequest
  (:init
   (&key
    ((:object_name __object_name) "")
    ((:object_pose __object_pose) (instance geometry_msgs::Pose :init))
    )
   (send-super :init)
   (setq _object_name (string __object_name))
   (setq _object_pose __object_pose)
   self)
  (:object_name
   (&optional __object_name)
   (if __object_name (setq _object_name __object_name)) _object_name)
  (:object_pose
   (&rest __object_pose)
   (if (keywordp (car __object_pose))
       (send* _object_pose __object_pose)
     (progn
       (if __object_pose (setq _object_pose (car __object_pose)))
       _object_pose)))
  (:serialization-length
   ()
   (+
    ;; string _object_name
    4 (length _object_name)
    ;; geometry_msgs/Pose _object_pose
    (send _object_pose :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _object_name
       (write-long (length _object_name) s) (princ _object_name s)
     ;; geometry_msgs/Pose _object_pose
       (send _object_pose :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _object_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _object_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; geometry_msgs/Pose _object_pose
     (send _object_pose :deserialize buf ptr-) (incf ptr- (send _object_pose :serialization-length))
   ;;
   self)
  )

(defclass scene_builder::UpdateObjectPoseResponse
  :super ros::object
  :slots (_success ))

(defmethod scene_builder::UpdateObjectPoseResponse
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

(defclass scene_builder::UpdateObjectPose
  :super ros::object
  :slots ())

(setf (get scene_builder::UpdateObjectPose :md5sum-) "ef6a5ae37f7d6bb9851ed408f196c7bc")
(setf (get scene_builder::UpdateObjectPose :datatype-) "scene_builder/UpdateObjectPose")
(setf (get scene_builder::UpdateObjectPose :request) scene_builder::UpdateObjectPoseRequest)
(setf (get scene_builder::UpdateObjectPose :response) scene_builder::UpdateObjectPoseResponse)

(defmethod scene_builder::UpdateObjectPoseRequest
  (:response () (instance scene_builder::UpdateObjectPoseResponse :init)))

(setf (get scene_builder::UpdateObjectPoseRequest :md5sum-) "ef6a5ae37f7d6bb9851ed408f196c7bc")
(setf (get scene_builder::UpdateObjectPoseRequest :datatype-) "scene_builder/UpdateObjectPoseRequest")
(setf (get scene_builder::UpdateObjectPoseRequest :definition-)
      "string object_name
geometry_msgs/Pose object_pose

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
---
bool success

")

(setf (get scene_builder::UpdateObjectPoseResponse :md5sum-) "ef6a5ae37f7d6bb9851ed408f196c7bc")
(setf (get scene_builder::UpdateObjectPoseResponse :datatype-) "scene_builder/UpdateObjectPoseResponse")
(setf (get scene_builder::UpdateObjectPoseResponse :definition-)
      "string object_name
geometry_msgs/Pose object_pose

================================================================================
MSG: geometry_msgs/Pose
# A representation of pose in free space, composed of position and orientation. 
Point position
Quaternion orientation

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

================================================================================
MSG: geometry_msgs/Quaternion
# This represents an orientation in free space in quaternion form.

float64 x
float64 y
float64 z
float64 w
---
bool success

")



(provide :scene_builder/UpdateObjectPose "ef6a5ae37f7d6bb9851ed408f196c7bc")


