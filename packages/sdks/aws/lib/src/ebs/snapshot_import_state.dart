// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_import_client_data.dart';
import 'snapshot_import_disk_container.dart';

/// Input properties used for looking up and filtering SnapshotImport resources.
class const SnapshotImportState({
  /// ARN of the EBS Snapshot.
  final pulumi.Input<String?>? arn,

  /// The client-specific data. Detailed below.
  final pulumi.Input<SnapshotImportClientData?>? clientData,

  /// The data encryption key identifier for the snapshot.
  final pulumi.Input<String?>? dataEncryptionKeyId,

  /// The description string for the import snapshot task.
  final pulumi.Input<String?>? description,

  /// Information about the disk container. Detailed below.
  final pulumi.Input<SnapshotImportDiskContainer?>? diskContainer,

  /// Specifies whether the destination snapshot of the imported image should be encrypted. The default KMS key for EBS is used unless you specify a non-default KMS key using KmsKeyId.
  final pulumi.Input<bool?>? encrypted,

  /// An identifier for the symmetric KMS key to use when creating the encrypted snapshot. This parameter is only required if you want to use a non-default KMS key; if this parameter is not specified, the default KMS key for EBS is used. If a KmsKeyId is specified, the Encrypted flag must also be set.
  final pulumi.Input<String?>? kmsKeyId,
  final pulumi.Input<String?>? outpostArn,

  /// Value from an Amazon-maintained list (`amazon`, `aws-marketplace`, `microsoft`) of snapshot owners.
  final pulumi.Input<String?>? ownerAlias,

  /// The AWS account ID of the EBS snapshot owner.
  final pulumi.Input<String?>? ownerId,

  /// Indicates whether to permanently restore an archived snapshot.
  final pulumi.Input<bool?>? permanentRestore,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the IAM Role the VM Import/Export service will assume. This role needs certain permissions. See https://docs.aws.amazon.com/vm-import/latest/userguide/vmie_prereqs.html#vmimport-role. Default: `vmimport`
  final pulumi.Input<String?>? roleName,

  /// The name of the storage tier. Valid values are `archive` and `standard`. Default value is `standard`.
  final pulumi.Input<String?>? storageTier,

  /// A map of tags to assign to the snapshot.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Specifies the number of days for which to temporarily restore an archived snapshot. Required for temporary restores only. The snapshot will be automatically re-archived after this period.
  final pulumi.Input<int?>? temporaryRestoreDays,
  final pulumi.Input<String?>? volumeId,

  /// The size of the drive in GiBs.
  final pulumi.Input<int?>? volumeSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clientData':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotImportClientData,
            Map<String, dynamic>
          >(clientData, (value) => value.toMap()),
      'dataEncryptionKeyId': ?dataEncryptionKeyId,
      'description': ?description,
      'diskContainer':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotImportDiskContainer,
            Map<String, dynamic>
          >(diskContainer, (value) => value.toMap()),
      'encrypted': ?encrypted,
      'kmsKeyId': ?kmsKeyId,
      'outpostArn': ?outpostArn,
      'ownerAlias': ?ownerAlias,
      'ownerId': ?ownerId,
      'permanentRestore': ?permanentRestore,
      'region': ?region,
      'roleName': ?roleName,
      'storageTier': ?storageTier,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'temporaryRestoreDays': ?temporaryRestoreDays,
      'volumeId': ?volumeId,
      'volumeSize': ?volumeSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clientData: pulumi.decodeOptionalObjectInput(
        map['clientData'],
        SnapshotImportClientData.fromMap,
      ),
      dataEncryptionKeyId: pulumi.decodeOptionalInput(
        map['dataEncryptionKeyId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diskContainer: pulumi.decodeOptionalObjectInput(
        map['diskContainer'],
        SnapshotImportDiskContainer.fromMap,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      outpostArn: pulumi.decodeOptionalInput(
        map['outpostArn'],
        pulumi.decodeString,
      ),
      ownerAlias: pulumi.decodeOptionalInput(
        map['ownerAlias'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      permanentRestore: pulumi.decodeOptionalInput(
        map['permanentRestore'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleName: pulumi.decodeOptionalInput(
        map['roleName'],
        pulumi.decodeString,
      ),
      storageTier: pulumi.decodeOptionalInput(
        map['storageTier'],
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
      temporaryRestoreDays: pulumi.decodeOptionalInput(
        map['temporaryRestoreDays'],
        pulumi.decodeInt,
      ),
      volumeId: pulumi.decodeOptionalInput(
        map['volumeId'],
        pulumi.decodeString,
      ),
      volumeSize: pulumi.decodeOptionalInput(
        map['volumeSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
