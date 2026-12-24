// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_import_sql_collector_operation_args_doc}
/// Arguments for getImportSqlCollectorOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_import_sql_collector_operation_args_doc}
class const GetImportSqlCollectorOperationArgs({
  /// Import SQL Collector arm name.
  required final pulumi.Input<String> importSqlCollectorsName,

  /// Assessment Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'importSqlCollectorsName': importSqlCollectorsName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      importSqlCollectorsName: pulumi.decodeInput(
        map['importSqlCollectorsName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
