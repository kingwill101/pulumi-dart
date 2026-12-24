// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_import_client_data.dart';
import 'snapshot_import_disk_container.dart';

/// {@template pulumi_ebs_snapshot_import_snapshot_import_args_doc}
/// The set of arguments for SnapshotImport.
/// {@endtemplate}
/// {@macro pulumi_ebs_snapshot_import_snapshot_import_args_doc}
class const SnapshotImportArgs({
  /// The client-specific data. Detailed below.
  final pulumi.Input<SnapshotImportClientData?>? clientData,

  /// The description string for the import snapshot task.
  final pulumi.Input<String?>? description,

  /// Information about the disk container. Detailed below.
  required final pulumi.Input<SnapshotImportDiskContainer> diskContainer,

  /// Specifies whether the destination snapshot of the imported image should be encrypted. The default KMS key for EBS is used unless you specify a non-default KMS key using KmsKeyId.
  final pulumi.Input<bool?>? encrypted,

  /// An identifier for the symmetric KMS key to use when creating the encrypted snapshot. This parameter is only required if you want to use a non-default KMS key; if this parameter is not specified, the default KMS key for EBS is used. If a KmsKeyId is specified, the Encrypted flag must also be set.
  final pulumi.Input<String?>? kmsKeyId,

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

  /// Specifies the number of days for which to temporarily restore an archived snapshot. Required for temporary restores only. The snapshot will be automatically re-archived after this period.
  final pulumi.Input<int?>? temporaryRestoreDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotImportClientData,
            Map<String, dynamic>
          >(clientData, (value) => value.toMap()),
      'description': ?description,
      'diskContainer':
          pulumi.Input.mapInputValue<
            SnapshotImportDiskContainer,
            Map<String, dynamic>
          >(diskContainer, (value) => value.toMap()),
      'encrypted': ?encrypted,
      'kmsKeyId': ?kmsKeyId,
      'permanentRestore': ?permanentRestore,
      'region': ?region,
      'roleName': ?roleName,
      'storageTier': ?storageTier,
      'tags': ?tags,
      'temporaryRestoreDays': ?temporaryRestoreDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientData: pulumi.decodeOptionalObjectInput(
        map['clientData'],
        SnapshotImportClientData.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      diskContainer: pulumi.decodeObjectInput(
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
      temporaryRestoreDays: pulumi.decodeOptionalInput(
        map['temporaryRestoreDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
