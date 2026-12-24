// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_node_pool_config_response.dart';
import 'bare_metal_node_pool_upgrade_policy_response.dart';
import 'resource_status_response.dart';

/// Result data returned by getBareMetalNodePool.
class const GetBareMetalNodePoolResult({
  /// Annotations on the bare metal node pool. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  final Map<String, String>? annotations,

  /// The time at which this bare metal node pool was created.
  final String? createTime,

  /// The time at which this bare metal node pool was deleted. If the resource is not deleted, this must be empty
  final String? deleteTime,

  /// The display name for the bare metal node pool.
  final String? displayName,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. Allows clients to perform consistent read-modify-writes through optimistic concurrency control.
  final String? etag,

  /// Immutable. The bare metal node pool resource name.
  final String? name,

  /// Node pool configuration.
  final BareMetalNodePoolConfigResponse? nodePoolConfig,

  /// If set, there are currently changes in flight to the bare metal node pool.
  final bool? reconciling,

  /// The current state of the bare metal node pool.
  final String? state,

  /// ResourceStatus representing the detailed node pool status.
  final ResourceStatusResponse? status,

  /// The unique identifier of the bare metal node pool.
  final String? uid,

  /// The time at which this bare metal node pool was last updated.
  final String? updateTime,

  /// The worker node pool upgrade policy.
  final BareMetalNodePoolUpgradePolicyResponse? upgradePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'etag': ?etag,
      'name': ?name,
      'nodePoolConfig': ?nodePoolConfig?.toMap(),
      'reconciling': ?reconciling,
      'state': ?state,
      'status': ?status?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
      'upgradePolicy': ?upgradePolicy?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodePoolConfig: pulumi.decodeNullableObject(
        map['nodePoolConfig'],
        BareMetalNodePoolConfigResponse.fromMap,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        ResourceStatusResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      upgradePolicy: pulumi.decodeNullableObject(
        map['upgradePolicy'],
        BareMetalNodePoolUpgradePolicyResponse.fromMap,
      ),
    );
  }
}
