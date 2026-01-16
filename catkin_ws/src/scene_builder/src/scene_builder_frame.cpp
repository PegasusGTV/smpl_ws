//
// Modified by arvind on 6/5/25
//


#include <ros/ros.h>
#include <ros/package.h>
#include <scene_builder.hpp>
// include for YAML
#include <yaml-cpp/yaml.h>

// TF2
#include <tf2_geometry_msgs/tf2_geometry_msgs.h>

void addObject(ros::ServiceClient& client, scene_builder::SceneObject& srv,
    int shape_type, const std::string& name,
    double px, double py, double pz,
    double dx, double dy, double dz,
    double ox, double oy, double oz, double ow)
{
    srv.request.shape_type = shape_type;
    srv.request.object_name = name;
    srv.request.position_x = px;
    srv.request.position_y = py;
    srv.request.position_z = pz;
    srv.request.dimension_x = dx;
    srv.request.dimension_y = dy;
    srv.request.dimension_z = dz;
    srv.request.orientation_x = ox;
    srv.request.orientation_y = oy;
    srv.request.orientation_z = oz;
    srv.request.orientation_w = ow;
    srv.request.colors.id = name;
    srv.request.colors.color.r = 211.0 / 255.0;
    srv.request.colors.color.g = 211.0 / 255.0;
    srv.request.colors.color.b = 211.0 / 255.0;
    srv.request.colors.color.a = 0.8;

    if (client.call(srv))
    {
        ROS_INFO("Added %s: Success %d", name.c_str(), srv.response.success);
    }
    else
    {
        ROS_ERROR("Failed to call service for %s", name.c_str());
    }
}

int main(int argc, char** argv)
{
    ros::init(argc, argv, "scene_builder_frame");
    ros::NodeHandle nh;
    ros::NodeHandle pnh("~");

    // check id recieved argument of sleep
    if (argc == 2)
    {
        ROS_INFO_STREAM("Sleeping for " << argv[1] << " seconds");
        ros::Duration(std::stod(argv[1])).sleep();
    }


    // before running this node, call service /scene_builder/remove_all_objects
    // to remove all objects from the scene
    ros::ServiceClient client_remove_all = nh.serviceClient<scene_builder::ObjDeleter>("scene_builder/remove_all_objects");
    scene_builder::ObjDeleter srv_remove_all;
    if (client_remove_all.call(srv_remove_all))
    {
        ROS_INFO("Success: %d", srv_remove_all.response.success);
    }
    else
    {
        ROS_ERROR("Failed to call service");
        return 1;
    }

    // Test the scene builder with ros services
    ros::ServiceClient client = nh.serviceClient<scene_builder::SceneObject>("scene_builder/add_object");
    scene_builder::SceneObject srv;
    addObject(client, srv, 1, "table", 0.95, 0.01, 0.949/2, 1.2, 0.59, 0.949, 0.0, 0.0, 0.0, 1.0);
    addObject(client, srv, 1, "Box_1", -0.35, 1.45, 1.85, 1.5, 1.5, 0.1, 0.0, 0.0, 0.0, 1.0);
    addObject(client, srv, 1, "Box_2", -0.28, 1.25, 1.1, 1.5, 1.5, 0.1, -0.7073867229429774, 0.0011261795589174277, -4.484018243776748e-07, 0.7068258313922854);
    addObject(client, srv, 1, "Box_3", -0.89, -0.05, 1.11, 2.22, 2.22, 0.148, 0.0, -0.7068247749357851, 0.0, 0.7073886750132324);
    addObject(client, srv, 1, "Box_4", -0.12, -1.3, 1.54, 0.15, 0.15, 1.5, 0.0, 0.0, 0.0, 1.0);
    addObject(client, srv, 1, "Box_5", -0.12, -1.4, 2.14, 0.15, 0.15, 1.5, -0.7073867229429774, 0.0011261795589174277, -4.484018243776748e-07, 0.7068258313922854);
    addObject(client, srv, 1, "Box_6", 1.84, 0.21, 0.98, 3.0, 3.0, 0.3, 0.0, -0.7068247749357851, 0.0, 0.7073886750132324);
    addObject(client, srv, 1, "Box_7", -0.33, 1.08, 1.69, 0.146, 0.146, 0.438, 0.38018791894865633, 0.0, 0.0, 0.9249092638121266);
    // addObject(client, srv, 1, "Box_8", 0.0, 0.0, 2.2, 1.0, 2.0, 0.2, 0.0, 0.0, 0.0, 1.0);
    // srv.request.shape_type = 1;
    // srv.request.object_name = "rod_left";
    // srv.request.position_x = 0.341429 - 0.4191;
    // srv.request.position_y = (1.218/2.) + 0.61165 + (0.025/2.);
    // srv.request.position_z = 0.973125 - 0.04314 + (0.9779/2.0);
    // srv.request.dimension_x = 0.025;
    // srv.request.dimension_y = 0.025;
    // srv.request.dimension_z = 977.9/1000.;

    // srv.request.colors.id = srv.request.object_name;
    // srv.request.colors.color.r = 211./255.;
    // srv.request.colors.color.g = 211./255.;
    // srv.request.colors.color.b = 211./255.;
    // srv.request.colors.color.a = 0.8;

    // if (client.call(srv))
    // {
    //     ROS_INFO("Success: %d", srv.response.success);
    // }
    // else
    // {
    //     ROS_ERROR("Failed to call service");
    //     return 1;
    // }

    // srv.request.shape_type = 1;
    // srv.request.object_name = "rod_right";
    // srv.request.position_y = -((1.218/2.) + 0.61165 + (0.045/2.));

    // srv.request.colors.id = srv.request.object_name;


    // if (client.call(srv))
    // {
    //     ROS_INFO("Success: %d", srv.response.success);
    // }
    // else
    // {
    //     ROS_ERROR("Failed to call service");
    //     return 1;
    // }


    // srv.request.shape_type = 1;
    // srv.request.object_name = "rod_left_top_1";
    // srv.request.position_y = (1.218/2.) + 0.61165 + 0.025 - 0.35052/2.;
    // srv.request.position_z = 0.973125 - 0.04314 + 0.9779 + 0.025/2;
    // srv.request.dimension_x = 0.025;
    // srv.request.dimension_y = 0.35052;
    // srv.request.dimension_z = 0.025;

    // srv.request.colors.id = srv.request.object_name;


    // if (client.call(srv))
    // {
    //     ROS_INFO("Success: %d", srv.response.success);
    // }
    // else
    // {
    //     ROS_ERROR("Failed to call service");
    //     return 1;
    // }

    // srv.request.shape_type = 1;
    // srv.request.object_name = "rod_right_top_1";
    // srv.request.position_y = -((1.218/2.) + 0.61165 + 0.025 - 0.35052/2.);
    // srv.request.position_z = 0.973125 - 0.04314 + 0.9779 + 0.025/2;
    // srv.request.dimension_x = 0.025;
    // srv.request.dimension_y = 0.35052;
    // srv.request.dimension_z = 0.025;

    // srv.request.colors.id = srv.request.object_name;


    // if (client.call(srv))
    // {
    //     ROS_INFO("Success: %d", srv.response.success);
    // }
    // else
    // {
    //     ROS_ERROR("Failed to call service");
    //     return 1;
    // }

    // srv.request.shape_type = 1;
    // srv.request.object_name = "rod_left_top_2";
    // srv.request.position_y = (1.218/2.) + 0.61165 + 0.025 - 0.35052 + 0.025/2.;
    // srv.request.position_z = 0.973125 - 0.04314 + 0.9779 + 0.025/2;
    // srv.request.dimension_x = 0.35052;
    // srv.request.dimension_y = 0.025;
    // srv.request.dimension_z = 0.025;

    // srv.request.colors.id = srv.request.object_name;


    // if (client.call(srv))
    // {
    //     ROS_INFO("Success: %d", srv.response.success);
    // }
    // else
    // {
    //     ROS_ERROR("Failed to call service");
    //     return 1;
    // }

    // srv.request.shape_type = 1;
    // srv.request.object_name = "rod_right_top_2";
    // srv.request.position_y = -((1.218/2.) + 0.61165 + 0.025 - 0.35052 + 0.025/2.);
    // srv.request.position_z = 0.973125 - 0.04314 + 0.9779 + 0.025/2;
    // srv.request.dimension_x = 0.35052;
    // srv.request.dimension_y = 0.025;
    // srv.request.dimension_z = 0.025;

    // srv.request.colors.id = srv.request.object_name;


    // if (client.call(srv))
    // {
    //     ROS_INFO("Success: %d", srv.response.success);
    // }
    // else
    // {
    //     ROS_ERROR("Failed to call service");
    //     return 1;
    // }

    // srv.request.shape_type = 1;
    // srv.request.object_name = "middle_rod_left";
    // srv.request.position_x = 0.88;
    // srv.request.position_y = 0.20;
    // srv.request.position_z = 0.85;
    // srv.request.dimension_x = 1.05;
    // srv.request.dimension_y = 0.05;
    // srv.request.dimension_z = 0.05;

    // srv.request.colors.id = srv.request.object_name;


    // if (client.call(srv))
    // {
    //     ROS_INFO("Success: %d", srv.response.success);
    // }
    // else
    // {
    //     ROS_ERROR("Failed to call service");
    //     return 1;
    // }

    // srv.request.shape_type = 1;
    // srv.request.object_name = "middle_rod_right";
    // srv.request.position_y = -0.20;
    // srv.request.colors.id = srv.request.object_name;


    // if (client.call(srv))
    // {
    //     ROS_INFO("Success: %d", srv.response.success);
    // }
    // else
    // {
    //     ROS_ERROR("Failed to call service");
    //     return 1;
    // }

    // read all objects from objects.yaml in the config folder
    std::string scene_builder_path = ros::package::getPath("scene_builder");
    std::string objects_description_path = scene_builder_path + "/config/objects.yaml";

    YAML::Node config = YAML::LoadFile(objects_description_path);
    for (auto object : config)
    {

        auto part = object.second;

        srv.request.shape_type = 4;
        srv.request.object_name = part["name"].as<std::string>();
        srv.request.mesh_resource = "package://scene_builder/meshes/frame_objects/stl/" + part["mesh_stl_name"].as<std::string>();
        srv.request.position_x = part["pose"]["position"]["x"].as<double>();
        srv.request.position_y = part["pose"]["position"]["y"].as<double>();
        srv.request.position_z = part["pose"]["position"]["z"].as<double>();
        srv.request.orientation_x = part["pose"]["orientation"]["x"].as<double>();
        srv.request.orientation_y= part["pose"]["orientation"]["y"].as<double>();
        srv.request.orientation_z = part["pose"]["orientation"]["z"].as<double>();
        srv.request.orientation_w = part["pose"]["orientation"]["w"].as<double>();

        srv.request.colors.id = srv.request.object_name;
        // make default color
        srv.request.colors.color.r = 0.5;
        srv.request.colors.color.g = 0.5;
        srv.request.colors.color.b = 0.5;
        srv.request.colors.color.a = 1.0;

        if (client.call(srv))
        {
            ROS_INFO("Success: %d", srv.response.success);
        }
        else
        {
            ROS_ERROR("Failed to call service");
            return 1;
        }
    }

    return 0;
}