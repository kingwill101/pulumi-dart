// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_status_response.dart';
import 'vmware_node_config_response.dart';
import 'vmware_node_pool_autoscaling_config_response.dart';

/// Result data returned by getVmwareNodePool.
class const GetVmwareNodePoolResult({
  /// Annotations on the node pool. This field has the same restrictions as Kubernetes annotations. The total size of all keys and values combined is limited to 256k. Key can have 2 segments: prefix (optional) and name (required), separated by a slash (/). Prefix must be a DNS subdomain. Name must be 63 characters or less, begin and end with alphanumerics, with dashes (-), underscores (_), dots (.), and alphanumerics between.
  final Map<String, String>? annotations,

  /// The node configuration of the node pool.
  final VmwareNodeConfigResponse? config,

  /// The time at which this node pool was created.
  final String? createTime,

  /// The time at which this node pool was deleted. If the resource is not deleted, this must be empty
  final String? deleteTime,

  /// The display name for the node pool.
  final String? displayName,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding. Allows clients to perform consistent read-modify-writes through optimistic concurrency control.
  final String? etag,

  /// Immutable. The resource name of this node pool.
  final String? name,

  /// Node pool autoscaling config for the node pool.
  final VmwareNodePoolAutoscalingConfigResponse? nodePoolAutoscaling,

  /// Anthos version for the node pool. Defaults to the user cluster version.
  final String? onPremVersion,

  /// If set, there are currently changes in flight to the node pool.
  final bool? reconciling,

  /// The current state of the node pool.
  final String? state,

  /// ResourceStatus representing the detailed VMware node pool state.
  final ResourceStatusResponse? status,

  /// The unique identifier of the node pool.
  final String? uid,

  /// The time at which this node pool was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'config': ?config?.toMap(),
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'etag': ?etag,
      'name': ?name,
      'nodePoolAutoscaling': ?nodePoolAutoscaling?.toMap(),
      'onPremVersion': ?onPremVersion,
      'reconciling': ?reconciling,
      'state': ?state,
      'status': ?status?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      config: pulumi.decodeNullableObject(
        map['config'],
        VmwareNodeConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodePoolAutoscaling: pulumi.decodeNullableObject(
        map['nodePoolAutoscaling'],
        VmwareNodePoolAutoscalingConfigResponse.fromMap,
      ),
      onPremVersion: pulumi.decodeOptional(
        map['onPremVersion'],
        pulumi.decodeString,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        ResourceStatusResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
