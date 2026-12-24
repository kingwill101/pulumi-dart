// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagegateway_stored_iscsi_volume_stored_iscsi_volume_args_doc}
/// The set of arguments for StoredIscsiVolume.
/// {@endtemplate}
/// {@macro pulumi_storagegateway_stored_iscsi_volume_stored_iscsi_volume_args_doc}
class const StoredIscsiVolumeArgs({
  /// The unique identifier for the gateway local disk that is configured as a stored volume.
  required final pulumi.Input<String> diskId,

  /// ARN of the gateway.
  required final pulumi.Input<String> gatewayArn,

  /// `true` to use Amazon S3 server side encryption with your own AWS KMS key, or `false` to use a key managed by Amazon S3. Optional.
  final pulumi.Input<bool?>? kmsEncrypted,

  /// ARN of the AWS KMS key used for Amazon S3 server side encryption. This value can only be set when `kmsEncrypted` is `true`.
  final pulumi.Input<String?>? kmsKey,

  /// The network interface of the gateway on which to expose the iSCSI target. Only IPv4 addresses are accepted.
  required final pulumi.Input<String> networkInterfaceId,

  /// Specify this field as `true` if you want to preserve the data on the local disk. Otherwise, specifying this field as false creates an empty volume.
  required final pulumi.Input<bool> preserveExistingData,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The snapshot ID of the snapshot to restore as the new stored volumeE.g., `snap-1122aabb`.
  final pulumi.Input<String?>? snapshotId,

  /// Key-value mapping of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the iSCSI target used by initiators to connect to the target and as a suffix for the target ARN. The target name must be unique across all volumes of a gateway.
  required final pulumi.Input<String> targetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskId': diskId,
      'gatewayArn': gatewayArn,
      'kmsEncrypted': ?kmsEncrypted,
      'kmsKey': ?kmsKey,
      'networkInterfaceId': networkInterfaceId,
      'preserveExistingData': preserveExistingData,
      'region': ?region,
      'snapshotId': ?snapshotId,
      'tags': ?tags,
      'targetName': targetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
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
      preserveExistingData: pulumi.decodeInput(
        map['preserveExistingData'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      snapshotId: pulumi.decodeOptionalInput(
        map['snapshotId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
    );
  }
}
