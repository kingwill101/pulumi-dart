// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_cluster_config_response_gkehub_v1alpha.dart';
import 'fleet_lifecycle_state_response_gkehub_v1alpha.dart';

/// Result data returned by getFleet.
class const GetFleetGkehubV1alphaResult({
  /// When the Fleet was created.
  final String? createTime,

  /// Optional. The default cluster configurations to apply across the fleet.
  final DefaultClusterConfigResponseGkehubV1alpha? defaultClusterConfig,

  /// When the Fleet was deleted.
  final String? deleteTime,

  /// Optional. A user-assigned display name of the Fleet. When present, it must be between 4 to 30 characters. Allowed characters are: lowercase and uppercase letters, numbers, hyphen, single-quote, double-quote, space, and exclamation point. Example: `Production Fleet`
  final String? displayName,

  /// Optional. Labels for this Fleet.
  final Map<String, String>? labels,

  /// The full, unique resource name of this fleet in the format of `projects/{project}/locations/{location}/fleets/{fleet}`. Each Google Cloud project can have at most one fleet resource, named "default".
  final String? name,

  /// State of the namespace resource.
  final FleetLifecycleStateResponseGkehubV1alpha? state,

  /// Google-generated UUID for this resource. This is unique across all Fleet resources. If a Fleet resource is deleted and another resource with the same name is created, it gets a different uid.
  final String? uid,

  /// When the Fleet was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'defaultClusterConfig': ?defaultClusterConfig?.toMap(),
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'labels': ?labels,
      'name': ?name,
      'state': ?state?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      defaultClusterConfig: pulumi.decodeNullableObject(
        map['defaultClusterConfig'],
        DefaultClusterConfigResponseGkehubV1alpha.fromMap,
      ),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeNullableObject(
        map['state'],
        FleetLifecycleStateResponseGkehubV1alpha.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
