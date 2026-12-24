// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_managed_database_sensitivity_label_args_doc}
/// Arguments for getManagedDatabaseSensitivityLabel.
/// {@endtemplate}
/// {@macro pulumi_sql_get_managed_database_sensitivity_label_args_doc}
class const GetManagedDatabaseSensitivityLabelArgs({
  /// The name of the column.
  required final pulumi.Input<String> columnName,

  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the schema.
  required final pulumi.Input<String> schemaName,

  /// The source of the sensitivity label.
  required final pulumi.Input<String> sensitivityLabelSource,

  /// The name of the table.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'databaseName': databaseName,
      'managedInstanceName': managedInstanceName,
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'sensitivityLabelSource': sensitivityLabelSource,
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
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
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
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
