;; Auto-generated. Do not edit!


(when (boundp 'scene_builder::SceneObject)
  (if (not (find-package "SCENE_BUILDER"))
    (make-package "SCENE_BUILDER"))
  (shadow 'SceneObject (find-package "SCENE_BUILDER")))
(unless (find-package "SCENE_BUILDER::SCENEOBJECT")
  (make-package "SCENE_BUILDER::SCENEOBJECT"))
(unless (find-package "SCENE_BUILDER::SCENEOBJECTREQUEST")
  (make-package "SCENE_BUILDER::SCENEOBJECTREQUEST"))
(unless (find-package "SCENE_BUILDER::SCENEOBJECTRESPONSE")
  (make-package "SCENE_BUILDER::SCENEOBJECTRESPONSE"))

(in-package "ROS")

(if (not (find-package "MOVEIT_MSGS"))
  (ros::roseus-add-msgs "moveit_msgs"))




(defclass scene_builder::SceneObjectRequest
  :super ros::object
  :slots (_object_name _shape_type _position_x _position_y _position_z _orientation_x _orientation_y _orientation_z _orientation_w _dimension_x _dimension_y _dimension_z _radius _mesh_resource _colors ))

(defmethod scene_builder::SceneObjectRequest
  (:init
   (&key
    ((:object_name __object_name) "")
    ((:shape_type __shape_type) 0)
    ((:position_x __position_x) 0.0)
    ((:position_y __position_y) 0.0)
    ((:position_z __position_z) 0.0)
    ((:orientation_x __orientation_x) 0.0)
    ((:orientation_y __orientation_y) 0.0)
    ((:orientation_z __orientation_z) 0.0)
    ((:orientation_w __orientation_w) 0.0)
    ((:dimension_x __dimension_x) 0.0)
    ((:dimension_y __dimension_y) 0.0)
    ((:dimension_z __dimension_z) 0.0)
    ((:radius __radius) 0.0)
    ((:mesh_resource __mesh_resource) "")
    ((:colors __colors) (instance moveit_msgs::ObjectColor :init))
    )
   (send-super :init)
   (setq _object_name (string __object_name))
   (setq _shape_type (round __shape_type))
   (setq _position_x (float __position_x))
   (setq _position_y (float __position_y))
   (setq _position_z (float __position_z))
   (setq _orientation_x (float __orientation_x))
   (setq _orientation_y (float __orientation_y))
   (setq _orientation_z (float __orientation_z))
   (setq _orientation_w (float __orientation_w))
   (setq _dimension_x (float __dimension_x))
   (setq _dimension_y (float __dimension_y))
   (setq _dimension_z (float __dimension_z))
   (setq _radius (float __radius))
   (setq _mesh_resource (string __mesh_resource))
   (setq _colors __colors)
   self)
  (:object_name
   (&optional __object_name)
   (if __object_name (setq _object_name __object_name)) _object_name)
  (:shape_type
   (&optional __shape_type)
   (if __shape_type (setq _shape_type __shape_type)) _shape_type)
  (:position_x
   (&optional __position_x)
   (if __position_x (setq _position_x __position_x)) _position_x)
  (:position_y
   (&optional __position_y)
   (if __position_y (setq _position_y __position_y)) _position_y)
  (:position_z
   (&optional __position_z)
   (if __position_z (setq _position_z __position_z)) _position_z)
  (:orientation_x
   (&optional __orientation_x)
   (if __orientation_x (setq _orientation_x __orientation_x)) _orientation_x)
  (:orientation_y
   (&optional __orientation_y)
   (if __orientation_y (setq _orientation_y __orientation_y)) _orientation_y)
  (:orientation_z
   (&optional __orientation_z)
   (if __orientation_z (setq _orientation_z __orientation_z)) _orientation_z)
  (:orientation_w
   (&optional __orientation_w)
   (if __orientation_w (setq _orientation_w __orientation_w)) _orientation_w)
  (:dimension_x
   (&optional __dimension_x)
   (if __dimension_x (setq _dimension_x __dimension_x)) _dimension_x)
  (:dimension_y
   (&optional __dimension_y)
   (if __dimension_y (setq _dimension_y __dimension_y)) _dimension_y)
  (:dimension_z
   (&optional __dimension_z)
   (if __dimension_z (setq _dimension_z __dimension_z)) _dimension_z)
  (:radius
   (&optional __radius)
   (if __radius (setq _radius __radius)) _radius)
  (:mesh_resource
   (&optional __mesh_resource)
   (if __mesh_resource (setq _mesh_resource __mesh_resource)) _mesh_resource)
  (:colors
   (&rest __colors)
   (if (keywordp (car __colors))
       (send* _colors __colors)
     (progn
       (if __colors (setq _colors (car __colors)))
       _colors)))
  (:serialization-length
   ()
   (+
    ;; string _object_name
    4 (length _object_name)
    ;; int32 _shape_type
    4
    ;; float64 _position_x
    8
    ;; float64 _position_y
    8
    ;; float64 _position_z
    8
    ;; float64 _orientation_x
    8
    ;; float64 _orientation_y
    8
    ;; float64 _orientation_z
    8
    ;; float64 _orientation_w
    8
    ;; float64 _dimension_x
    8
    ;; float64 _dimension_y
    8
    ;; float64 _dimension_z
    8
    ;; float64 _radius
    8
    ;; string _mesh_resource
    4 (length _mesh_resource)
    ;; moveit_msgs/ObjectColor _colors
    (send _colors :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _object_name
       (write-long (length _object_name) s) (princ _object_name s)
     ;; int32 _shape_type
       (write-long _shape_type s)
     ;; float64 _position_x
       (sys::poke _position_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _position_y
       (sys::poke _position_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _position_z
       (sys::poke _position_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _orientation_x
       (sys::poke _orientation_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _orientation_y
       (sys::poke _orientation_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _orientation_z
       (sys::poke _orientation_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _orientation_w
       (sys::poke _orientation_w (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _dimension_x
       (sys::poke _dimension_x (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _dimension_y
       (sys::poke _dimension_y (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _dimension_z
       (sys::poke _dimension_z (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _radius
       (sys::poke _radius (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; string _mesh_resource
       (write-long (length _mesh_resource) s) (princ _mesh_resource s)
     ;; moveit_msgs/ObjectColor _colors
       (send _colors :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _object_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _object_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; int32 _shape_type
     (setq _shape_type (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float64 _position_x
     (setq _position_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_y
     (setq _position_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _position_z
     (setq _position_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _orientation_x
     (setq _orientation_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _orientation_y
     (setq _orientation_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _orientation_z
     (setq _orientation_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _orientation_w
     (setq _orientation_w (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _dimension_x
     (setq _dimension_x (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _dimension_y
     (setq _dimension_y (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _dimension_z
     (setq _dimension_z (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _radius
     (setq _radius (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; string _mesh_resource
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _mesh_resource (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; moveit_msgs/ObjectColor _colors
     (send _colors :deserialize buf ptr-) (incf ptr- (send _colors :serialization-length))
   ;;
   self)
  )

(defclass scene_builder::SceneObjectResponse
  :super ros::object
  :slots (_success ))

(defmethod scene_builder::SceneObjectResponse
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

(defclass scene_builder::SceneObject
  :super ros::object
  :slots ())

(setf (get scene_builder::SceneObject :md5sum-) "c4246e017a310f562356ebc908262682")
(setf (get scene_builder::SceneObject :datatype-) "scene_builder/SceneObject")
(setf (get scene_builder::SceneObject :request) scene_builder::SceneObjectRequest)
(setf (get scene_builder::SceneObject :response) scene_builder::SceneObjectResponse)

(defmethod scene_builder::SceneObjectRequest
  (:response () (instance scene_builder::SceneObjectResponse :init)))

(setf (get scene_builder::SceneObjectRequest :md5sum-) "c4246e017a310f562356ebc908262682")
(setf (get scene_builder::SceneObjectRequest :datatype-) "scene_builder/SceneObjectRequest")
(setf (get scene_builder::SceneObjectRequest :definition-)
      "string object_name
int32 shape_type
float64 position_x
float64 position_y
float64 position_z
float64 orientation_x
float64 orientation_y
float64 orientation_z
float64 orientation_w
float64 dimension_x
float64 dimension_y
float64 dimension_z
float64 radius
string mesh_resource
moveit_msgs/ObjectColor colors

================================================================================
MSG: moveit_msgs/ObjectColor
# The object id for which we specify color
string id

# The value of the color
std_msgs/ColorRGBA color

================================================================================
MSG: std_msgs/ColorRGBA
float32 r
float32 g
float32 b
float32 a
---
bool success
")

(setf (get scene_builder::SceneObjectResponse :md5sum-) "c4246e017a310f562356ebc908262682")
(setf (get scene_builder::SceneObjectResponse :datatype-) "scene_builder/SceneObjectResponse")
(setf (get scene_builder::SceneObjectResponse :definition-)
      "string object_name
int32 shape_type
float64 position_x
float64 position_y
float64 position_z
float64 orientation_x
float64 orientation_y
float64 orientation_z
float64 orientation_w
float64 dimension_x
float64 dimension_y
float64 dimension_z
float64 radius
string mesh_resource
moveit_msgs/ObjectColor colors

================================================================================
MSG: moveit_msgs/ObjectColor
# The object id for which we specify color
string id

# The value of the color
std_msgs/ColorRGBA color

================================================================================
MSG: std_msgs/ColorRGBA
float32 r
float32 g
float32 b
float32 a
---
bool success
")



(provide :scene_builder/SceneObject "c4246e017a310f562356ebc908262682")


