// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_config.dart';
import 'instance_tier.dart';
import 'network_config.dart';

/// {@template pulumi_file_v1_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_file_v1_instance_args_doc}
class const InstanceArgs({
  /// The description of the instance (2048 characters or less).
  final pulumi.Input<String?>? description,

  /// Server-specified ETag for the instance resource to prevent simultaneous updates from overwriting each other.
  final pulumi.Input<String?>? etag,

  /// File system shares on the instance. For this version, only a single file share is supported.
  final pulumi.Input<List<FileShareConfig>?>? fileShares,

  /// Required. The name of the instance to create. The name must be unique for the specified project and location.
  required final pulumi.Input<String> instanceId,

  /// KMS key name used for data encryption.
  final pulumi.Input<String?>? kmsKeyName,

  /// Resource labels to represent user provided metadata.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// VPC networks to which the instance is connected. For this version, only a single network is supported.
  final pulumi.Input<List<NetworkConfig>?>? networks,
  final pulumi.Input<String?>? project,

  /// The service tier of the instance.
  final pulumi.Input<InstanceTier?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'etag': ?etag,
      'fileShares':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileShareConfig>,
            List<Map<String, dynamic>>
          >(
            fileShares,
            (value) =>
                pulumi.Input.encodeList<FileShareConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'instanceId': instanceId,
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'location': ?location,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkConfig>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<NetworkConfig, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'project': ?project,
      'tier': ?pulumi.Input.mapOptionalInputValue<InstanceTier, String>(
        tier,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      fileShares: pulumi.decodeOptionalInput(
        map['fileShares'],
        (value) => pulumi.decodeObjectList(value, FileShareConfig.fromMap),
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(value, NetworkConfig.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      tier: pulumi.decodeEnumOptionalInput(map['tier'], InstanceTier.fromValue),
    );
  }
}
