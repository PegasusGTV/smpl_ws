; Auto-generated. Do not edit!


(cl:in-package scene_builder-srv)


;//! \htmlinclude ObjDeleter-request.msg.html

(cl:defclass <ObjDeleter-request> (roslisp-msg-protocol:ros-message)
  ((name
    :reader name
    :initarg :name
    :type cl:string
    :initform ""))
)

(cl:defclass ObjDeleter-request (<ObjDeleter-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ObjDeleter-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ObjDeleter-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name scene_builder-srv:<ObjDeleter-request> is deprecated: use scene_builder-srv:ObjDeleter-request instead.")))

(cl:ensure-generic-function 'name-val :lambda-list '(m))
(cl:defmethod name-val ((m <ObjDeleter-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader scene_builder-srv:name-val is deprecated.  Use scene_builder-srv:name instead.")
  (name m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ObjDeleter-request>) ostream)
  "Serializes a message object of type '<ObjDeleter-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'name))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ObjDeleter-request>) istream)
  "Deserializes a message object of type '<ObjDeleter-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ObjDeleter-request>)))
  "Returns string type for a service object of type '<ObjDeleter-request>"
  "scene_builder/ObjDeleterRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ObjDeleter-request)))
  "Returns string type for a service object of type 'ObjDeleter-request"
  "scene_builder/ObjDeleterRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ObjDeleter-request>)))
  "Returns md5sum for a message object of type '<ObjDeleter-request>"
  "d08a3b641c2f8680fbdfb1ea2e17a3e1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ObjDeleter-request)))
  "Returns md5sum for a message object of type 'ObjDeleter-request"
  "d08a3b641c2f8680fbdfb1ea2e17a3e1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ObjDeleter-request>)))
  "Returns full string definition for message of type '<ObjDeleter-request>"
  (cl:format cl:nil "string name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ObjDeleter-request)))
  "Returns full string definition for message of type 'ObjDeleter-request"
  (cl:format cl:nil "string name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ObjDeleter-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'name))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ObjDeleter-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ObjDeleter-request
    (cl:cons ':name (name msg))
))
;//! \htmlinclude ObjDeleter-response.msg.html

(cl:defclass <ObjDeleter-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass ObjDeleter-response (<ObjDeleter-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ObjDeleter-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ObjDeleter-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name scene_builder-srv:<ObjDeleter-response> is deprecated: use scene_builder-srv:ObjDeleter-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <ObjDeleter-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader scene_builder-srv:success-val is deprecated.  Use scene_builder-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ObjDeleter-response>) ostream)
  "Serializes a message object of type '<ObjDeleter-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ObjDeleter-response>) istream)
  "Deserializes a message object of type '<ObjDeleter-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ObjDeleter-response>)))
  "Returns string type for a service object of type '<ObjDeleter-response>"
  "scene_builder/ObjDeleterResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ObjDeleter-response)))
  "Returns string type for a service object of type 'ObjDeleter-response"
  "scene_builder/ObjDeleterResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ObjDeleter-response>)))
  "Returns md5sum for a message object of type '<ObjDeleter-response>"
  "d08a3b641c2f8680fbdfb1ea2e17a3e1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ObjDeleter-response)))
  "Returns md5sum for a message object of type 'ObjDeleter-response"
  "d08a3b641c2f8680fbdfb1ea2e17a3e1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ObjDeleter-response>)))
  "Returns full string definition for message of type '<ObjDeleter-response>"
  (cl:format cl:nil "bool success~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ObjDeleter-response)))
  "Returns full string definition for message of type 'ObjDeleter-response"
  (cl:format cl:nil "bool success~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ObjDeleter-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ObjDeleter-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ObjDeleter-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ObjDeleter)))
  'ObjDeleter-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ObjDeleter)))
  'ObjDeleter-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ObjDeleter)))
  "Returns string type for a service object of type '<ObjDeleter>"
  "scene_builder/ObjDeleter")