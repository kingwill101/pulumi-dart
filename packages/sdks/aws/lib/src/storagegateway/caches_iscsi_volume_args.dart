// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagegateway_caches_iscsi_volume_caches_iscsi_volume_args_doc}
/// The set of arguments for CachesIscsiVolume.
/// {@endtemplate}
/// {@macro pulumi_storagegateway_caches_iscsi_volume_caches_iscsi_volume_args_doc}
class const CachesIscsiVolumeArgs({
  /// ARN of the gateway.
  required final pulumi.Input<String> gatewayArn,

  /// Set to `true` to use Amazon S3 server side encryption with your own AWS KMS key, or `false` to use a key managed by Amazon S3.
  final pulumi.Input<bool?>? kmsEncrypted,

  /// ARN of the AWS KMS key used for Amazon S3 server side encryption. Is required when `kmsEncrypted` is set.
  final pulumi.Input<String?>? kmsKey,

  /// The network interface of the gateway on which to expose the iSCSI target. Only IPv4 addresses are accepted.
  required final pulumi.Input<String> networkInterfaceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The snapshot ID of the snapshot to restore as the new cached volumeE.g., `snap-1122aabb`.
  final pulumi.Input<String?>? snapshotId,

  /// The ARN for an existing volume. Specifying this ARN makes the new volume into an exact copy of the specified existing volume's latest recovery point. The `volumeSizeInBytes` value for this new volume must be equal to or larger than the size of the existing volume, in bytes.
  final pulumi.Input<String?>? sourceVolumeArn,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the iSCSI target used by initiators to connect to the target and as a suffix for the target ARN. The target name must be unique across all volumes of a gateway.
  required final pulumi.Input<String> targetName,

  /// The size of the volume in bytes.
  required final pulumi.Input<int> volumeSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayArn': gatewayArn,
      'kmsEncrypted': ?kmsEncrypted,
      'kmsKey': ?kmsKey,
      'networkInterfaceId': networkInterfaceId,
      'region': ?region,
      'snapshotId': ?snapshotId,
      'sourceVolumeArn': ?sourceVolumeArn,
      'tags': ?tags,
      'targetName': targetName,
      'volumeSizeInBytes': volumeSizeInBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayArn: pulumi.decodeInput(map['gatewayArn'], pulumi.decodeString),
      kmsEncrypted: pulumi.decodeOptionalInput(
        map['kmsEncrypted'],
        pulumi.decodeBool,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotId: pulumi.decodeOptionalInput(
        map['snapshotId'],
        pulumi.decodeString,
      ),
      sourceVolumeArn: pulumi.decodeOptionalInput(
        map['sourceVolumeArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
      volumeSizeInBytes: pulumi.decodeInput(
        map['volumeSizeInBytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
