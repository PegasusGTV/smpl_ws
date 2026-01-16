// Auto-generated. Do not edit!

// (in-package scene_builder.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;
let moveit_msgs = _finder('moveit_msgs');

//-----------------------------------------------------------


//-----------------------------------------------------------

class SceneObjectRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.object_name = null;
      this.shape_type = null;
      this.position_x = null;
      this.position_y = null;
      this.position_z = null;
      this.orientation_x = null;
      this.orientation_y = null;
      this.orientation_z = null;
      this.orientation_w = null;
      this.dimension_x = null;
      this.dimension_y = null;
      this.dimension_z = null;
      this.radius = null;
      this.mesh_resource = null;
      this.colors = null;
    }
    else {
      if (initObj.hasOwnProperty('object_name')) {
        this.object_name = initObj.object_name
      }
      else {
        this.object_name = '';
      }
      if (initObj.hasOwnProperty('shape_type')) {
        this.shape_type = initObj.shape_type
      }
      else {
        this.shape_type = 0;
      }
      if (initObj.hasOwnProperty('position_x')) {
        this.position_x = initObj.position_x
      }
      else {
        this.position_x = 0.0;
      }
      if (initObj.hasOwnProperty('position_y')) {
        this.position_y = initObj.position_y
      }
      else {
        this.position_y = 0.0;
      }
      if (initObj.hasOwnProperty('position_z')) {
        this.position_z = initObj.position_z
      }
      else {
        this.position_z = 0.0;
      }
      if (initObj.hasOwnProperty('orientation_x')) {
        this.orientation_x = initObj.orientation_x
      }
      else {
        this.orientation_x = 0.0;
      }
      if (initObj.hasOwnProperty('orientation_y')) {
        this.orientation_y = initObj.orientation_y
      }
      else {
        this.orientation_y = 0.0;
      }
      if (initObj.hasOwnProperty('orientation_z')) {
        this.orientation_z = initObj.orientation_z
      }
      else {
        this.orientation_z = 0.0;
      }
      if (initObj.hasOwnProperty('orientation_w')) {
        this.orientation_w = initObj.orientation_w
      }
      else {
        this.orientation_w = 0.0;
      }
      if (initObj.hasOwnProperty('dimension_x')) {
        this.dimension_x = initObj.dimension_x
      }
      else {
        this.dimension_x = 0.0;
      }
      if (initObj.hasOwnProperty('dimension_y')) {
        this.dimension_y = initObj.dimension_y
      }
      else {
        this.dimension_y = 0.0;
      }
      if (initObj.hasOwnProperty('dimension_z')) {
        this.dimension_z = initObj.dimension_z
      }
      else {
        this.dimension_z = 0.0;
      }
      if (initObj.hasOwnProperty('radius')) {
        this.radius = initObj.radius
      }
      else {
        this.radius = 0.0;
      }
      if (initObj.hasOwnProperty('mesh_resource')) {
        this.mesh_resource = initObj.mesh_resource
      }
      else {
        this.mesh_resource = '';
      }
      if (initObj.hasOwnProperty('colors')) {
        this.colors = initObj.colors
      }
      else {
        this.colors = new moveit_msgs.msg.ObjectColor();
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SceneObjectRequest
    // Serialize message field [object_name]
    bufferOffset = _serializer.string(obj.object_name, buffer, bufferOffset);
    // Serialize message field [shape_type]
    bufferOffset = _serializer.int32(obj.shape_type, buffer, bufferOffset);
    // Serialize message field [position_x]
    bufferOffset = _serializer.float64(obj.position_x, buffer, bufferOffset);
    // Serialize message field [position_y]
    bufferOffset = _serializer.float64(obj.position_y, buffer, bufferOffset);
    // Serialize message field [position_z]
    bufferOffset = _serializer.float64(obj.position_z, buffer, bufferOffset);
    // Serialize message field [orientation_x]
    bufferOffset = _serializer.float64(obj.orientation_x, buffer, bufferOffset);
    // Serialize message field [orientation_y]
    bufferOffset = _serializer.float64(obj.orientation_y, buffer, bufferOffset);
    // Serialize message field [orientation_z]
    bufferOffset = _serializer.float64(obj.orientation_z, buffer, bufferOffset);
    // Serialize message field [orientation_w]
    bufferOffset = _serializer.float64(obj.orientation_w, buffer, bufferOffset);
    // Serialize message field [dimension_x]
    bufferOffset = _serializer.float64(obj.dimension_x, buffer, bufferOffset);
    // Serialize message field [dimension_y]
    bufferOffset = _serializer.float64(obj.dimension_y, buffer, bufferOffset);
    // Serialize message field [dimension_z]
    bufferOffset = _serializer.float64(obj.dimension_z, buffer, bufferOffset);
    // Serialize message field [radius]
    bufferOffset = _serializer.float64(obj.radius, buffer, bufferOffset);
    // Serialize message field [mesh_resource]
    bufferOffset = _serializer.string(obj.mesh_resource, buffer, bufferOffset);
    // Serialize message field [colors]
    bufferOffset = moveit_msgs.msg.ObjectColor.serialize(obj.colors, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SceneObjectRequest
    let len;
    let data = new SceneObjectRequest(null);
    // Deserialize message field [object_name]
    data.object_name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [shape_type]
    data.shape_type = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [position_x]
    data.position_x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [position_y]
    data.position_y = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [position_z]
    data.position_z = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [orientation_x]
    data.orientation_x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [orientation_y]
    data.orientation_y = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [orientation_z]
    data.orientation_z = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [orientation_w]
    data.orientation_w = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [dimension_x]
    data.dimension_x = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [dimension_y]
    data.dimension_y = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [dimension_z]
    data.dimension_z = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [radius]
    data.radius = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [mesh_resource]
    data.mesh_resource = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [colors]
    data.colors = moveit_msgs.msg.ObjectColor.deserialize(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.object_name);
    length += _getByteLength(object.mesh_resource);
    length += moveit_msgs.msg.ObjectColor.getMessageSize(object.colors);
    return length + 100;
  }

  static datatype() {
    // Returns string type for a service object
    return 'scene_builder/SceneObjectRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ac1414ea1c377ee47bbd6356a4679c26';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string object_name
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
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SceneObjectRequest(null);
    if (msg.object_name !== undefined) {
      resolved.object_name = msg.object_name;
    }
    else {
      resolved.object_name = ''
    }

    if (msg.shape_type !== undefined) {
      resolved.shape_type = msg.shape_type;
    }
    else {
      resolved.shape_type = 0
    }

    if (msg.position_x !== undefined) {
      resolved.position_x = msg.position_x;
    }
    else {
      resolved.position_x = 0.0
    }

    if (msg.position_y !== undefined) {
      resolved.position_y = msg.position_y;
    }
    else {
      resolved.position_y = 0.0
    }

    if (msg.position_z !== undefined) {
      resolved.position_z = msg.position_z;
    }
    else {
      resolved.position_z = 0.0
    }

    if (msg.orientation_x !== undefined) {
      resolved.orientation_x = msg.orientation_x;
    }
    else {
      resolved.orientation_x = 0.0
    }

    if (msg.orientation_y !== undefined) {
      resolved.orientation_y = msg.orientation_y;
    }
    else {
      resolved.orientation_y = 0.0
    }

    if (msg.orientation_z !== undefined) {
      resolved.orientation_z = msg.orientation_z;
    }
    else {
      resolved.orientation_z = 0.0
    }

    if (msg.orientation_w !== undefined) {
      resolved.orientation_w = msg.orientation_w;
    }
    else {
      resolved.orientation_w = 0.0
    }

    if (msg.dimension_x !== undefined) {
      resolved.dimension_x = msg.dimension_x;
    }
    else {
      resolved.dimension_x = 0.0
    }

    if (msg.dimension_y !== undefined) {
      resolved.dimension_y = msg.dimension_y;
    }
    else {
      resolved.dimension_y = 0.0
    }

    if (msg.dimension_z !== undefined) {
      resolved.dimension_z = msg.dimension_z;
    }
    else {
      resolved.dimension_z = 0.0
    }

    if (msg.radius !== undefined) {
      resolved.radius = msg.radius;
    }
    else {
      resolved.radius = 0.0
    }

    if (msg.mesh_resource !== undefined) {
      resolved.mesh_resource = msg.mesh_resource;
    }
    else {
      resolved.mesh_resource = ''
    }

    if (msg.colors !== undefined) {
      resolved.colors = moveit_msgs.msg.ObjectColor.Resolve(msg.colors)
    }
    else {
      resolved.colors = new moveit_msgs.msg.ObjectColor()
    }

    return resolved;
    }
};

class SceneObjectResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
    }
    else {
      if (initObj.hasOwnProperty('success')) {
        this.success = initObj.success
      }
      else {
        this.success = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type SceneObjectResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type SceneObjectResponse
    let len;
    let data = new SceneObjectResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'scene_builder/SceneObjectResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '358e233cde0c8a8bcfea4ce193f8fc15';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool success
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new SceneObjectResponse(null);
    if (msg.success !== undefined) {
      resolved.success = msg.success;
    }
    else {
      resolved.success = false
    }

    return resolved;
    }
};

module.exports = {
  Request: SceneObjectRequest,
  Response: SceneObjectResponse,
  md5sum() { return 'c4246e017a310f562356ebc908262682'; },
  datatype() { return 'scene_builder/SceneObject'; }
};
