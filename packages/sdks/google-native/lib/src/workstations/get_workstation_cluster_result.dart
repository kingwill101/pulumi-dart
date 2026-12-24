// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_cluster_config_response.dart';
import 'status_response.dart';

/// Result data returned by getWorkstationCluster.
class const GetWorkstationClusterResult({
  /// Optional. Client-specified annotations.
  final Map<String, String>? annotations,

  /// Status conditions describing the workstation cluster's current state.
  final List<StatusResponse>? conditions,

  /// The private IP address of the control plane for this workstation cluster. Workstation VMs need access to this IP address to work with the service, so make sure that your firewall rules allow egress from the workstation VMs to this address.
  final String? controlPlaneIp,

  /// Time when this workstation cluster was created.
  final String? createTime,

  /// Whether this workstation cluster is in degraded mode, in which case it may require user action to restore full functionality. Details can be found in conditions.
  final bool? degraded,

  /// Time when this workstation cluster was soft-deleted.
  final String? deleteTime,

  /// Optional. Human-readable name for this workstation cluster.
  final String? displayName,

  /// Optional. Checksum computed by the server. May be sent on update and delete requests to make sure that the client has an up-to-date value before proceeding.
  final String? etag,

  /// Optional. [Labels](https://cloud.google.com/workstations/docs/label-resources) that are applied to the workstation cluster and that are also propagated to the underlying Compute Engine resources.
  final Map<String, String>? labels,

  /// Identifier. Full name of this workstation cluster.
  final String? name,

  /// Immutable. Name of the Compute Engine network in which instances associated with this workstation cluster will be created.
  final String? network,

  /// Optional. Configuration for private workstation cluster.
  final PrivateClusterConfigResponse? privateClusterConfig,

  /// Indicates whether this workstation cluster is currently being updated to match its intended state.
  final bool? reconciling,

  /// Immutable. Name of the Compute Engine subnetwork in which instances associated with this workstation cluster will be created. Must be part of the subnetwork specified for this workstation cluster.
  final String? subnetwork,

  /// A system-assigned unique identifier for this workstation cluster.
  final String? uid,

  /// Time when this workstation cluster was most recently updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StatusResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'controlPlaneIp': ?controlPlaneIp,
      'createTime': ?createTime,
      'degraded': ?degraded,
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'network': ?network,
      'privateClusterConfig': ?privateClusterConfig?.toMap(),
      'reconciling': ?reconciling,
      'subnetwork': ?subnetwork,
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
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, StatusResponse.fromMap),
      ),
      controlPlaneIp: pulumi.decodeOptional(
        map['controlPlaneIp'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      degraded: pulumi.decodeOptional(map['degraded'], pulumi.decodeBool),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      privateClusterConfig: pulumi.decodeNullableObject(
        map['privateClusterConfig'],
        PrivateClusterConfigResponse.fromMap,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      subnetwork: pulumi.decodeOptional(map['subnetwork'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
