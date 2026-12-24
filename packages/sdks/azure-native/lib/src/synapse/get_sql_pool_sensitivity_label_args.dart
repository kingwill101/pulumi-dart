// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_get_sql_pool_sensitivity_label_args_doc}
/// Arguments for getSqlPoolSensitivityLabel.
/// {@endtemplate}
/// {@macro pulumi_synapse_get_sql_pool_sensitivity_label_args_doc}
class const GetSqlPoolSensitivityLabelArgs({
  /// The name of the column.
  required final pulumi.Input<String> columnName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the schema.
  required final pulumi.Input<String> schemaName,

  /// The source of the sensitivity label.
  required final pulumi.Input<String> sensitivityLabelSource,

  /// SQL pool name
  required final pulumi.Input<String> sqlPoolName,

  /// The name of the table.
  required final pulumi.Input<String> tableName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'sensitivityLabelSource': sensitivityLabelSource,
      'sqlPoolName': sqlPoolName,
      'tableName': tableName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      sensitivityLabelSource: pulumi.decodeInput(
        map['sensitivityLabelSource'],
        pulumi.decodeString,
      ),
      sqlPoolName: pulumi.decodeInput(map['sqlPoolName'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
