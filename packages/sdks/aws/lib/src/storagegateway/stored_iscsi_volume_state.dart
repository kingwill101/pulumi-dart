// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StoredIscsiVolume resources.
class const StoredIscsiVolumeState({
  /// Volume ARN, e.g., `arn:aws:storagegateway:us-east-1:123456789012:gateway/sgw-12345678/volume/vol-12345678`.
  final pulumi.Input<String?>? arn,

  /// Whether mutual CHAP is enabled for the iSCSI target.
  final pulumi.Input<bool?>? chapEnabled,

  /// The unique identifier for the gateway local disk that is configured as a stored volume.
  final pulumi.Input<String?>? diskId,

  /// ARN of the gateway.
  final pulumi.Input<String?>? gatewayArn,

  /// `true` to use Amazon S3 server side encryption with your own AWS KMS key, or `false` to use a key managed by Amazon S3. Optional.
  final pulumi.Input<bool?>? kmsEncrypted,

  /// ARN of the AWS KMS key used for Amazon S3 server side encryption. This value can only be set when `kmsEncrypted` is `true`.
  final pulumi.Input<String?>? kmsKey,

  /// Logical disk number.
  final pulumi.Input<int?>? lunNumber,

  /// The network interface of the gateway on which to expose the iSCSI target. Only IPv4 addresses are accepted.
  final pulumi.Input<String?>? networkInterfaceId,

  /// The port used to communicate with iSCSI targets.
  final pulumi.Input<int?>? networkInterfacePort,

  /// Specify this field as `true` if you want to preserve the data on the local disk. Otherwise, specifying this field as false creates an empty volume.
  final pulumi.Input<bool?>? preserveExistingData,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The snapshot ID of the snapshot to restore as the new stored volumeE.g., `snap-1122aabb`.
  final pulumi.Input<String?>? snapshotId,

  /// Key-value mapping of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Target ARN, e.g., `arn:aws:storagegateway:us-east-1:123456789012:gateway/sgw-12345678/target/iqn.1997-05.com.amazon:TargetName`.
  final pulumi.Input<String?>? targetArn,

  /// The name of the iSCSI target used by initiators to connect to the target and as a suffix for the target ARN. The target name must be unique across all volumes of a gateway.
  final pulumi.Input<String?>? targetName,

  /// A value that indicates whether a storage volume is attached to, detached from, or is in the process of detaching from a gateway.
  final pulumi.Input<String?>? volumeAttachmentStatus,

  /// Volume ID, e.g., `vol-12345678`.
  final pulumi.Input<String?>? volumeId,

  /// The size of the data stored on the volume in bytes.
  final pulumi.Input<int?>? volumeSizeInBytes,

  /// indicates the state of the storage volume.
  final pulumi.Input<String?>? volumeStatus,

  /// indicates the type of the volume.
  final pulumi.Input<String?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'chapEnabled': ?chapEnabled,
      'diskId': ?diskId,
      'gatewayArn': ?gatewayArn,
      'kmsEncrypted': ?kmsEncrypted,
      'kmsKey': ?kmsKey,
      'lunNumber': ?lunNumber,
      'networkInterfaceId': ?networkInterfaceId,
      'networkInterfacePort': ?networkInterfacePort,
      'preserveExistingData': ?preserveExistingData,
      'region': ?region,
      'snapshotId': ?snapshotId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetArn': ?targetArn,
      'targetName': ?targetName,
      'volumeAttachmentStatus': ?volumeAttachmentStatus,
      'volumeId': ?volumeId,
      'volumeSizeInBytes': ?volumeSizeInBytes,
      'volumeStatus': ?volumeStatus,
      'volumeType': ?volumeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      chapEnabled: pulumi.decodeOptionalInput(
        map['chapEnabled'],
        pulumi.decodeBool,
      ),
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      gatewayArn: pulumi.decodeOptionalInput(
        map['gatewayArn'],
        pulumi.decodeString,
      ),
      kmsEncrypted: pulumi.decodeOptionalInput(
        map['kmsEncrypted'],
        pulumi.decodeBool,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      lunNumber: pulumi.decodeOptionalInput(map['lunNumber'], pulumi.decodeInt),
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      networkInterfacePort: pulumi.decodeOptionalInput(
        map['networkInterfacePort'],
        pulumi.decodeInt,
      ),
      preserveExistingData: pulumi.decodeOptionalInput(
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetArn: pulumi.decodeOptionalInput(
        map['targetArn'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeOptionalInput(
        map['targetName'],
        pulumi.decodeString,
      ),
      volumeAttachmentStatus: pulumi.decodeOptionalInput(
        map['volumeAttachmentStatus'],
        pulumi.decodeString,
      ),
      volumeId: pulumi.decodeOptionalInput(
        map['volumeId'],
        pulumi.decodeString,
      ),
      volumeSizeInBytes: pulumi.decodeOptionalInput(
        map['volumeSizeInBytes'],
        pulumi.decodeInt,
      ),
      volumeStatus: pulumi.decodeOptionalInput(
        map['volumeStatus'],
        pulumi.decodeString,
      ),
      volumeType: pulumi.decodeOptionalInput(
        map['volumeType'],
        pulumi.decodeString,
      ),
    );
  }
}
