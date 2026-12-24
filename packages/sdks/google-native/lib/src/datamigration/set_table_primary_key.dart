// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options to configure rule type SetTablePrimaryKey. The rule is used to specify the columns and name to configure/alter the primary key of a table. The rule filter field can refer to one entity. The rule scope can be one of: Table.
class const SetTablePrimaryKey({
  /// Optional. Name for the primary key
  final pulumi.Input<String?>? primaryKey,

  /// List of column names for the primary key
  required final pulumi.Input<List<String>> primaryKeyColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryKey': ?primaryKey,
      'primaryKeyColumns': primaryKeyColumns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      primaryKeyColumns: pulumi.decodeInput(
        map['primaryKeyColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
