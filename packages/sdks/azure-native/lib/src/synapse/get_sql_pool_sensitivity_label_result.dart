// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSqlPoolSensitivityLabel.
class const GetSqlPoolSensitivityLabelResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The column name.
  final String? columnName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The information type.
  final String? informationType,

  /// The information type ID.
  final String? informationTypeId,

  /// Is sensitivity recommendation disabled. Applicable for recommended sensitivity label only. Specifies whether the sensitivity recommendation on this column is disabled (dismissed) or not.
  final bool? isDisabled,

  /// The label ID.
  final String? labelId,

  /// The label name.
  final String? labelName,

  /// managed by
  final String? managedBy,

  /// The name of the resource
  final String? name,
  final String? rank,

  /// The schema name.
  final String? schemaName,

  /// The table name.
  final String? tableName,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'columnName': ?columnName,
      'id': ?id,
      'informationType': ?informationType,
      'informationTypeId': ?informationTypeId,
      'isDisabled': ?isDisabled,
      'labelId': ?labelId,
      'labelName': ?labelName,
      'managedBy': ?managedBy,
      'name': ?name,
      'rank': ?rank,
      'schemaName': ?schemaName,
      'tableName': ?tableName,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      columnName: pulumi.decodeOptional(map['columnName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      informationType: pulumi.decodeOptional(
        map['informationType'],
        pulumi.decodeString,
      ),
      informationTypeId: pulumi.decodeOptional(
        map['informationTypeId'],
        pulumi.decodeString,
      ),
      isDisabled: pulumi.decodeOptional(map['isDisabled'], pulumi.decodeBool),
      labelId: pulumi.decodeOptional(map['labelId'], pulumi.decodeString),
      labelName: pulumi.decodeOptional(map['labelName'], pulumi.decodeString),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      rank: pulumi.decodeOptional(map['rank'], pulumi.decodeString),
      schemaName: pulumi.decodeOptional(map['schemaName'], pulumi.decodeString),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
