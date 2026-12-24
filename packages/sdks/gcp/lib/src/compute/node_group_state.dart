// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_group_autoscaling_policy.dart';
import 'node_group_maintenance_window.dart';
import 'node_group_share_settings.dart';

/// Input properties used for looking up and filtering NodeGroup resources.
class const NodeGroupState({
  /// If you use sole-tenant nodes for your workloads, you can use the node
  /// group autoscaler to automatically manage the sizes of your node groups.
  /// One of `initialSize` or `autoscalingPolicy` must be configured on resource creation.
  /// Structure is documented below.
  final pulumi.Input<NodeGroupAutoscalingPolicy?>? autoscalingPolicy,

  /// Creation timestamp in RFC3339 text format.
  final pulumi.Input<String?>? creationTimestamp,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional textual description of the resource.
  final pulumi.Input<String?>? description,

  /// The initial number of nodes in the node group. One of `initialSize` or `autoscalingPolicy` must be configured on resource creation.
  final pulumi.Input<int?>? initialSize,

  /// (Optional, Beta)
  /// Specifies the frequency of planned maintenance events. Set to one of the following:
  /// - AS_NEEDED: Hosts are eligible to receive infrastructure and hypervisor updates as they become available.
  /// - RECURRENT: Hosts receive planned infrastructure and hypervisor updates on a periodic basis, but not more frequently than every 28 days. This minimizes the number of planned maintenance operations on individual hosts and reduces the frequency of disruptions, both live migrations and terminations, on individual VMs.
  /// Possible values are: `AS_NEEDED`, `RECURRENT`.
  final pulumi.Input<String?>? maintenanceInterval,

  /// Specifies how to handle instances when a node in the group undergoes maintenance. Set to one of: DEFAULT, RESTART_IN_PLACE, or MIGRATE_WITHIN_NODE_GROUP. The default value is DEFAULT.
  final pulumi.Input<String?>? maintenancePolicy,

  /// contains properties for the timeframe of maintenance
  /// Structure is documented below.
  final pulumi.Input<NodeGroupMaintenanceWindow?>? maintenanceWindow,

  /// Name of the resource.
  final pulumi.Input<String?>? name,

  /// The URL of the node template to which this node group belongs.
  final pulumi.Input<String?>? nodeTemplate,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// Share settings for the node group.
  /// Structure is documented below.
  final pulumi.Input<NodeGroupShareSettings?>? shareSettings,

  /// The total number of nodes in the node group.
  final pulumi.Input<int?>? size,

  /// Zone where this node group is located
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupAutoscalingPolicy,
            Map<String, dynamic>
          >(autoscalingPolicy, (value) => value.toMap()),
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'initialSize': ?initialSize,
      'maintenanceInterval': ?maintenanceInterval,
      'maintenancePolicy': ?maintenancePolicy,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'name': ?name,
      'nodeTemplate': ?nodeTemplate,
      'project': ?project,
      'selfLink': ?selfLink,
      'shareSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NodeGroupShareSettings,
            Map<String, dynamic>
          >(shareSettings, (value) => value.toMap()),
      'size': ?size,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingPolicy: pulumi.decodeOptionalObjectInput(
        map['autoscalingPolicy'],
        NodeGroupAutoscalingPolicy.fromMap,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      initialSize: pulumi.decodeOptionalInput(
        map['initialSize'],
        pulumi.decodeInt,
      ),
      maintenanceInterval: pulumi.decodeOptionalInput(
        map['maintenanceInterval'],
        pulumi.decodeString,
      ),
      maintenancePolicy: pulumi.decodeOptionalInput(
        map['maintenancePolicy'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        NodeGroupMaintenanceWindow.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeTemplate: pulumi.decodeOptionalInput(
        map['nodeTemplate'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      shareSettings: pulumi.decodeOptionalObjectInput(
        map['shareSettings'],
        NodeGroupShareSettings.fromMap,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
