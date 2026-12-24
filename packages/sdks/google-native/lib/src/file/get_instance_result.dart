// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_config_response.dart';
import 'network_config_response.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// The time when the instance was created.
  final String? createTime,

  /// The description of the instance (2048 characters or less).
  final String? description,

  /// Server-specified ETag for the instance resource to prevent simultaneous updates from overwriting each other.
  final String? etag,

  /// File system shares on the instance. For this version, only a single file share is supported.
  final List<FileShareConfigResponse>? fileShares,

  /// KMS key name used for data encryption.
  final String? kmsKeyName,

  /// Resource labels to represent user provided metadata.
  final Map<String, String>? labels,

  /// The resource name of the instance, in the format `projects/{project}/locations/{location}/instances/{instance}`.
  final String? name,

  /// VPC networks to which the instance is connected. For this version, only a single network is supported.
  final List<NetworkConfigResponse>? networks,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// The instance state.
  final String? state,

  /// Additional information about the instance state, if available.
  final String? statusMessage,

  /// Field indicates all the reasons the instance is in "SUSPENDED" state.
  final List<String>? suspensionReasons,

  /// The service tier of the instance.
  final String? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'fileShares': ?switch (fileShares) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FileShareConfigResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'name': ?name,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<NetworkConfigResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'satisfiesPzs': ?satisfiesPzs,
      'state': ?state,
      'statusMessage': ?statusMessage,
      'suspensionReasons': ?suspensionReasons,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fileShares: pulumi.decodeOptional(
        map['fileShares'],
        (value) =>
            pulumi.decodeObjectList(value, FileShareConfigResponse.fromMap),
      ),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkConfigResponse.fromMap),
      ),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      suspensionReasons: pulumi.decodeOptional(
        map['suspensionReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptional(map['tier'], pulumi.decodeString),
    );
  }
}
