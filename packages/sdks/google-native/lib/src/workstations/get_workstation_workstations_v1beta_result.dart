// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkstation.
class const GetWorkstationWorkstationsV1betaResult({
  /// Optional. Client-specified annotations.
  final Map<String, String>? annotations,

  /// Time when this workstation was created.
  final String? createTime,

  /// Time when this workstation was soft-deleted.
  final String? deleteTime,

  /// Optional. Human-readable name for this workstation.
  final String? displayName,

  /// Optional. Environment variables passed to the workstation container's entrypoint.
  final Map<String, String>? env,

  /// Optional. Checksum computed by the server. May be sent on update and delete requests to make sure that the client has an up-to-date value before proceeding.
  final String? etag,

  /// Host to which clients can send HTTPS traffic that will be received by the workstation. Authorized traffic will be received to the workstation as HTTP on port 80. To send traffic to a different port, clients may prefix the host with the destination port in the format `{port}-{host}`.
  final String? host,

  /// Optional. [Labels](https://cloud.google.com/workstations/docs/label-resources) that are applied to the workstation and that are also propagated to the underlying Compute Engine resources.
  final Map<String, String>? labels,

  /// Identifier. Full name of this workstation.
  final String? name,

  /// Indicates whether this workstation is currently being updated to match its intended state.
  final bool? reconciling,

  /// Time when this workstation was most recently successfully started, regardless of the workstation's initial state.
  final String? startTime,

  /// Current state of the workstation.
  final String? state,

  /// A system-assigned unique identifier for this workstation.
  final String? uid,

  /// Time when this workstation was most recently updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'displayName': ?displayName,
      'env': ?env,
      'etag': ?etag,
      'host': ?host,
      'labels': ?labels,
      'name': ?name,
      'reconciling': ?reconciling,
      'startTime': ?startTime,
      'state': ?state,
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
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      env: pulumi.decodeOptional(
        map['env'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      host: pulumi.decodeOptional(map['host'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
