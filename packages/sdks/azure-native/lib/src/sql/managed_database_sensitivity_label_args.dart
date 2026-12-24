// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sensitivity_label_rank.dart';

/// {@template pulumi_sql_managed_database_sensitivity_label_args_doc}
/// The set of arguments for ManagedDatabaseSensitivityLabel.
/// {@endtemplate}
/// {@macro pulumi_sql_managed_database_sensitivity_label_args_doc}
class const ManagedDatabaseSensitivityLabelArgs({
  final pulumi.Input<dynamic>? clientClassificationSource,

  /// The name of the column.
  required final pulumi.Input<String> columnName,

  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The information type.
  final pulumi.Input<String?>? informationType,

  /// The information type ID.
  final pulumi.Input<String?>? informationTypeId,

  /// The label ID.
  final pulumi.Input<String?>? labelId,

  /// The label name.
  final pulumi.Input<String?>? labelName,

  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,
  final pulumi.Input<SensitivityLabelRank?>? rank,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the schema.
  required final pulumi.Input<String> schemaName,

  /// The source of the sensitivity label.
  final pulumi.Input<String?>? sensitivityLabelSource,

  /// The name of the table.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientClassificationSource': ?clientClassificationSource,
      'columnName': columnName,
      'databaseName': databaseName,
      'informationType': ?informationType,
      'informationTypeId': ?informationTypeId,
      'labelId': ?labelId,
      'labelName': ?labelName,
      'managedInstanceName': managedInstanceName,
      'rank': ?pulumi.Input.mapOptionalInputValue<SensitivityLabelRank, String>(
        rank,
        (value) => value.wireValue,
      ),
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'sensitivityLabelSource': ?sensitivityLabelSource,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientClassificationSource: pulumi.decodeOptionalInput(
        map['clientClassificationSource'],
        (value) => value,
      ),
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      informationType: pulumi.decodeOptionalInput(
        map['informationType'],
        pulumi.decodeString,
      ),
      informationTypeId: pulumi.decodeOptionalInput(
        map['informationTypeId'],
        pulumi.decodeString,
      ),
      labelId: pulumi.decodeOptionalInput(map['labelId'], pulumi.decodeString),
      labelName: pulumi.decodeOptionalInput(
        map['labelName'],
        pulumi.decodeString,
      ),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      rank: pulumi.decodeEnumOptionalInput(
        map['rank'],
        SensitivityLabelRank.fromValue,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
      sensitivityLabelSource: pulumi.decodeOptionalInput(
        map['sensitivityLabelSource'],
        pulumi.decodeString,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
