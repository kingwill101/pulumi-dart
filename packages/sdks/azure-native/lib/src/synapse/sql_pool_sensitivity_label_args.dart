// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sensitivity_label_rank.dart';

/// {@template pulumi_synapse_sql_pool_sensitivity_label_args_doc}
/// The set of arguments for SqlPoolSensitivityLabel.
/// {@endtemplate}
/// {@macro pulumi_synapse_sql_pool_sensitivity_label_args_doc}
class const SqlPoolSensitivityLabelArgs({
  /// The name of the column.
  required final pulumi.Input<String> columnName,

  /// The information type.
  final pulumi.Input<String?>? informationType,

  /// The information type ID.
  final pulumi.Input<String?>? informationTypeId,

  /// The label ID.
  final pulumi.Input<String?>? labelId,

  /// The label name.
  final pulumi.Input<String?>? labelName,
  final pulumi.Input<SensitivityLabelRank?>? rank,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the schema.
  required final pulumi.Input<String> schemaName,

  /// The source of the sensitivity label.
  final pulumi.Input<String?>? sensitivityLabelSource,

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
      'informationType': ?informationType,
      'informationTypeId': ?informationTypeId,
      'labelId': ?labelId,
      'labelName': ?labelName,
      'rank': ?pulumi.Input.mapOptionalInputValue<SensitivityLabelRank, String>(
        rank,
        (value) => value.wireValue,
      ),
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
      'sensitivityLabelSource': ?sensitivityLabelSource,
      'sqlPoolName': sqlPoolName,
      'tableName': tableName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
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
      sqlPoolName: pulumi.decodeInput(map['sqlPoolName'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
