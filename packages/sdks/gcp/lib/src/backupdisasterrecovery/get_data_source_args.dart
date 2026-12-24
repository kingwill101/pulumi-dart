// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backupdisasterrecovery_get_data_source_get_data_source_args_doc}
/// Arguments for getDataSource.
/// {@endtemplate}
/// {@macro pulumi_backupdisasterrecovery_get_data_source_get_data_source_args_doc}
class const GetDataSourceArgs({
  /// The ID of the Backup Vault in which the Data Source belongs.
  required final pulumi.Input<String> backupVaultId,

  /// The ID of the Data Source.
  required final pulumi.Input<String> dataSourceId,

  /// The location in which the Data Source belongs.
  required final pulumi.Input<String> location,

  /// The Google Cloud Project in which the Data Source belongs.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupVaultId': backupVaultId,
      'dataSourceId': dataSourceId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupVaultId: pulumi.decodeInput(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      dataSourceId: pulumi.decodeInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
