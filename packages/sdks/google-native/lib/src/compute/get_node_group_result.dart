// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_group_autoscaling_policy_response.dart';
import 'node_group_maintenance_window_response.dart';
import 'share_settings_response.dart';

/// Result data returned by getNodeGroup.
class const GetNodeGroupResult({
  /// Specifies how autoscaling should behave.
  final NodeGroupAutoscalingPolicyResponse? autoscalingPolicy,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this property when you create the resource.
  final String? description,
  final String? fingerprint,

  /// The type of the resource. Always compute#nodeGroup for node group.
  final String? kind,

  /// An opaque location hint used to place the Node close to other resources. This field is for use by internal tools that use the public API. The location hint here on the NodeGroup overrides any location_hint present in the NodeTemplate.
  final String? locationHint,

  /// Specifies the frequency of planned maintenance events. The accepted values are: `AS_NEEDED` and `RECURRENT`.
  final String? maintenanceInterval,

  /// Specifies how to handle instances when a node in the group undergoes maintenance. Set to one of: DEFAULT, RESTART_IN_PLACE, or MIGRATE_WITHIN_NODE_GROUP. The default value is DEFAULT. For more information, see Maintenance policies.
  final String? maintenancePolicy,
  final NodeGroupMaintenanceWindowResponse? maintenanceWindow,

  /// The name of the resource, provided by the client when initially creating the resource. The resource name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// URL of the node template to create the node group from.
  final String? nodeTemplate,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,

  /// Share-settings for the node group
  final ShareSettingsResponse? shareSettings,

  /// The total number of nodes in the node group.
  final int? size,
  final String? status,

  /// The name of the zone where the node group resides, such as us-central1-a.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingPolicy': ?autoscalingPolicy?.toMap(),
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'fingerprint': ?fingerprint,
      'kind': ?kind,
      'locationHint': ?locationHint,
      'maintenanceInterval': ?maintenanceInterval,
      'maintenancePolicy': ?maintenancePolicy,
      'maintenanceWindow': ?maintenanceWindow?.toMap(),
      'name': ?name,
      'nodeTemplate': ?nodeTemplate,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'shareSettings': ?shareSettings?.toMap(),
      'size': ?size,
      'status': ?status,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingPolicy: pulumi.decodeNullableObject(
        map['autoscalingPolicy'],
        NodeGroupAutoscalingPolicyResponse.fromMap,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      fingerprint: pulumi.decodeOptional(
        map['fingerprint'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      locationHint: pulumi.decodeOptional(
        map['locationHint'],
        pulumi.decodeString,
      ),
      maintenanceInterval: pulumi.decodeOptional(
        map['maintenanceInterval'],
        pulumi.decodeString,
      ),
      maintenancePolicy: pulumi.decodeOptional(
        map['maintenancePolicy'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeNullableObject(
        map['maintenanceWindow'],
        NodeGroupMaintenanceWindowResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeTemplate: pulumi.decodeOptional(
        map['nodeTemplate'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      shareSettings: pulumi.decodeNullableObject(
        map['shareSettings'],
        ShareSettingsResponse.fromMap,
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
