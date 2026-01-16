; Auto-generated. Do not edit!


(cl:in-package scene_builder-srv)


;//! \htmlinclude UpdateObjectPose-request.msg.html

(cl:defclass <UpdateObjectPose-request> (roslisp-msg-protocol:ros-message)
  ((object_name
    :reader object_name
    :initarg :object_name
    :type cl:string
    :initform "")
   (object_pose
    :reader object_pose
    :initarg :object_pose
    :type geometry_msgs-msg:Pose
    :initform (cl:make-instance 'geometry_msgs-msg:Pose)))
)

(cl:defclass UpdateObjectPose-request (<UpdateObjectPose-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <UpdateObjectPose-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'UpdateObjectPose-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name scene_builder-srv:<UpdateObjectPose-request> is deprecated: use scene_builder-srv:UpdateObjectPose-request instead.")))

(cl:ensure-generic-function 'object_name-val :lambda-list '(m))
(cl:defmethod object_name-val ((m <UpdateObjectPose-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader scene_builder-srv:object_name-val is deprecated.  Use scene_builder-srv:object_name instead.")
  (object_name m))

(cl:ensure-generic-function 'object_pose-val :lambda-list '(m))
(cl:defmethod object_pose-val ((m <UpdateObjectPose-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader scene_builder-srv:object_pose-val is deprecated.  Use scene_builder-srv:object_pose instead.")
  (object_pose m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <UpdateObjectPose-request>) ostream)
  "Serializes a message object of type '<UpdateObjectPose-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'object_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'object_name))
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'object_pose) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <UpdateObjectPose-request>) istream)
  "Deserializes a message object of type '<UpdateObjectPose-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'object_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'object_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'object_pose) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<UpdateObjectPose-request>)))
  "Returns string type for a service object of type '<UpdateObjectPose-request>"
  "scene_builder/UpdateObjectPoseRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'UpdateObjectPose-request)))
  "Returns string type for a service object of type 'UpdateObjectPose-request"
  "scene_builder/UpdateObjectPoseRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<UpdateObjectPose-request>)))
  "Returns md5sum for a message object of type '<UpdateObjectPose-request>"
  "ef6a5ae37f7d6bb9851ed408f196c7bc")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'UpdateObjectPose-request)))
  "Returns md5sum for a message object of type 'UpdateObjectPose-request"
  "ef6a5ae37f7d6bb9851ed408f196c7bc")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<UpdateObjectPose-request>)))
  "Returns full string definition for message of type '<UpdateObjectPose-request>"
  (cl:format cl:nil "string object_name~%geometry_msgs/Pose object_pose~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'UpdateObjectPose-request)))
  "Returns full string definition for message of type 'UpdateObjectPose-request"
  (cl:format cl:nil "string object_name~%geometry_msgs/Pose object_pose~%~%================================================================================~%MSG: geometry_msgs/Pose~%# A representation of pose in free space, composed of position and orientation. ~%Point position~%Quaternion orientation~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%================================================================================~%MSG: geometry_msgs/Quaternion~%# This represents an orientation in free space in quaternion form.~%~%float64 x~%float64 y~%float64 z~%float64 w~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <UpdateObjectPose-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'object_name))
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'object_pose))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <UpdateObjectPose-request>))
  "Converts a ROS message object to a list"
  (cl:list 'UpdateObjectPose-request
    (cl:cons ':object_name (object_name msg))
    (cl:cons ':object_pose (object_pose msg))
))
;//! \htmlinclude UpdateObjectPose-response.msg.html

(cl:defclass <UpdateObjectPose-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass UpdateObjectPose-response (<UpdateObjectPose-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <UpdateObjectPose-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'UpdateObjectPose-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name scene_builder-srv:<UpdateObjectPose-response> is deprecated: use scene_builder-srv:UpdateObjectPose-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <UpdateObjectPose-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader scene_builder-srv:success-val is deprecated.  Use scene_builder-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <UpdateObjectPose-response>) ostream)
  "Serializes a message object of type '<UpdateObjectPose-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <UpdateObjectPose-response>) istream)
  "Deserializes a message object of type '<UpdateObjectPose-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<UpdateObjectPose-response>)))
  "Returns string type for a service object of type '<UpdateObjectPose-response>"
  "scene_builder/UpdateObjectPoseResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'UpdateObjectPose-response)))
  "Returns string type for a service object of type 'UpdateObjectPose-response"
  "scene_builder/UpdateObjectPoseResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<UpdateObjectPose-response>)))
  "Returns md5sum for a message object of type '<UpdateObjectPose-response>"
  "ef6a5ae37f7d6bb9851ed408f196c7bc")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'UpdateObjectPose-response)))
  "Returns md5sum for a message object of type 'UpdateObjectPose-response"
  "ef6a5ae37f7d6bb9851ed408f196c7bc")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<UpdateObjectPose-response>)))
  "Returns full string definition for message of type '<UpdateObjectPose-response>"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'UpdateObjectPose-response)))
  "Returns full string definition for message of type 'UpdateObjectPose-response"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <UpdateObjectPose-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <UpdateObjectPose-response>))
  "Converts a ROS message object to a list"
  (cl:list 'UpdateObjectPose-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'UpdateObjectPose)))
  'UpdateObjectPose-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'UpdateObjectPose)))
  'UpdateObjectPose-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'UpdateObjectPose)))
  "Returns string type for a service object of type '<UpdateObjectPose>"
  "scene_builder/UpdateObjectPose")