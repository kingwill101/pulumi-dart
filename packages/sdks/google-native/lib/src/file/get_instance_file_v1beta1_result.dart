// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'directory_services_config_response.dart';
import 'file_share_config_response_file_v1beta1.dart';
import 'network_config_response_file_v1beta1.dart';

/// Result data returned by getInstance.
class const GetInstanceFileV1beta1Result({
  /// The storage capacity of the instance in gigabytes (GB = 1024^3 bytes). This capacity can be increased up to `max_capacity_gb` GB in multipliers of `capacity_step_size_gb` GB.
  final String? capacityGb,

  /// The increase/decrease capacity step size.
  final String? capacityStepSizeGb,

  /// The time when the instance was created.
  final String? createTime,

  /// The description of the instance (2048 characters or less).
  final String? description,

  /// Directory Services configuration for Kerberos-based authentication. Should only be set if protocol is "NFS_V4_1".
  final DirectoryServicesConfigResponse? directoryServices,

  /// Server-specified ETag for the instance resource to prevent simultaneous updates from overwriting each other.
  final String? etag,

  /// File system shares on the instance. For this version, only a single file share is supported.
  final List<FileShareConfigResponseFileV1beta1>? fileShares,

  /// KMS key name used for data encryption.
  final String? kmsKeyName,

  /// Resource labels to represent user provided metadata.
  final Map<String, String>? labels,

  /// The max capacity of the instance.
  final String? maxCapacityGb,

  /// The max number of shares allowed.
  final String? maxShareCount,

  /// Indicates whether this instance uses a multi-share configuration with which it can have more than one file-share or none at all. File-shares are added, updated and removed through the separate file-share APIs.
  final bool? multiShareEnabled,

  /// The resource name of the instance, in the format `projects/{project_id}/locations/{location_id}/instances/{instance_id}`.
  final String? name,

  /// VPC networks to which the instance is connected. For this version, only a single network is supported.
  final List<NetworkConfigResponseFileV1beta1>? networks,

  /// Immutable. The protocol indicates the access protocol for all shares in the instance. This field is immutable and it cannot be changed after the instance has been created. Default value: `NFS_V3`.
  final String? protocol,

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
      'capacityGb': ?capacityGb,
      'capacityStepSizeGb': ?capacityStepSizeGb,
      'createTime': ?createTime,
      'description': ?description,
      'directoryServices': ?directoryServices?.toMap(),
      'etag': ?etag,
      'fileShares': ?switch (fileShares) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FileShareConfigResponseFileV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'maxCapacityGb': ?maxCapacityGb,
      'maxShareCount': ?maxShareCount,
      'multiShareEnabled': ?multiShareEnabled,
      'name': ?name,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkConfigResponseFileV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'protocol': ?protocol,
      'satisfiesPzs': ?satisfiesPzs,
      'state': ?state,
      'statusMessage': ?statusMessage,
      'suspensionReasons': ?suspensionReasons,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityGb: pulumi.decodeOptional(map['capacityGb'], pulumi.decodeString),
      capacityStepSizeGb: pulumi.decodeOptional(
        map['capacityStepSizeGb'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      directoryServices: pulumi.decodeNullableObject(
        map['directoryServices'],
        DirectoryServicesConfigResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fileShares: pulumi.decodeOptional(
        map['fileShares'],
        (value) => pulumi.decodeObjectList(
          value,
          FileShareConfigResponseFileV1beta1.fromMap,
        ),
      ),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxCapacityGb: pulumi.decodeOptional(
        map['maxCapacityGb'],
        pulumi.decodeString,
      ),
      maxShareCount: pulumi.decodeOptional(
        map['maxShareCount'],
        pulumi.decodeString,
      ),
      multiShareEnabled: pulumi.decodeOptional(
        map['multiShareEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkConfigResponseFileV1beta1.fromMap,
        ),
      ),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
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
