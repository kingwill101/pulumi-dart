// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_sensitivity_label_args_doc}
/// Arguments for getSensitivityLabel.
/// {@endtemplate}
/// {@macro pulumi_sql_get_sensitivity_label_args_doc}
class const GetSensitivityLabelArgs({
  /// The name of the column.
  required final pulumi.Input<String> columnName,

  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the schema.
  required final pulumi.Input<String> schemaName,

  /// The source of the sensitivity label.
  required final pulumi.Input<String> sensitivityLabelSource,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name of the table.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'sensitivityLabelSource': sensitivityLabelSource,
      'serverName': serverName,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      sensitivityLabelSource: pulumi.decodeInput(
        map['sensitivityLabelSource'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
