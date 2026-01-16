
(cl:in-package :asdf)

(defsystem "scene_builder-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :geometry_msgs-msg
               :moveit_msgs-msg
)
  :components ((:file "_package")
    (:file "ObjDeleter" :depends-on ("_package_ObjDeleter"))
    (:file "_package_ObjDeleter" :depends-on ("_package"))
    (:file "SceneObject" :depends-on ("_package_SceneObject"))
    (:file "_package_SceneObject" :depends-on ("_package"))
    (:file "UpdateObjectPose" :depends-on ("_package_UpdateObjectPose"))
    (:file "_package_UpdateObjectPose" :depends-on ("_package"))
  ))