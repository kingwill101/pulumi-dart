// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backupdisasterrecovery_get_data_sources_get_data_sources_args_doc}
/// Arguments for getDataSources.
/// {@endtemplate}
/// {@macro pulumi_backupdisasterrecovery_get_data_sources_get_data_sources_args_doc}
class const GetDataSourcesArgs({
  /// The ID of the Backup Vault in which the Data Source belongs.
  required final pulumi.Input<String> backupVaultId,

  /// An expression to filter the results. For example, data_source_gcp_resource.type="compute.googleapis.com/Instance"
  final pulumi.Input<String?>? filter,

  /// The location in which the Data Source belongs.
  required final pulumi.Input<String> location,

  /// An expression to order the results. For example, createTime desc
  final pulumi.Input<String?>? orderBy,

  /// The Google Cloud Project in which the Data Source belongs.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupVaultId': backupVaultId,
      'filter': ?filter,
      'location': location,
      'orderBy': ?orderBy,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupVaultId: pulumi.decodeInput(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
