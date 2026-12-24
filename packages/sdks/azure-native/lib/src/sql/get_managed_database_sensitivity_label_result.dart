// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedDatabaseSensitivityLabel.
class const GetManagedDatabaseSensitivityLabelResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,
  final String? clientClassificationSource,

  /// The column name.
  final String? columnName,

  /// Resource ID.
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

  /// Resource that manages the sensitivity label.
  final String? managedBy,

  /// Resource name.
  final String? name,
  final String? rank,

  /// The schema name.
  final String? schemaName,

  /// The table name.
  final String? tableName,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'clientClassificationSource': ?clientClassificationSource,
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
      clientClassificationSource: pulumi.decodeOptional(
        map['clientClassificationSource'],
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
