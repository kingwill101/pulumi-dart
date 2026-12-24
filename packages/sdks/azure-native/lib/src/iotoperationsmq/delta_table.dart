// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delta_table_schema.dart';

/// Delta table properties
class const DeltaTable({
  /// Schema list supported.
  required final pulumi.Input<List<DeltaTableSchema>> schema,

  /// Delta table name.
  required final pulumi.Input<String> tableName,

  /// Delta table path.
  final pulumi.Input<String?>? tablePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schema':
          pulumi.Input.mapInputValue<
            List<DeltaTableSchema>,
            List<Map<String, dynamic>>
          >(
            schema,
            (value) =>
                pulumi.Input.encodeList<DeltaTableSchema, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tableName': tableName,
      'tablePath': ?tablePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schema: pulumi.decodeInput(
        map['schema'],
        (value) => pulumi.decodeObjectList(value, DeltaTableSchema.fromMap),
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      tablePath: pulumi.decodeOptionalInput(
        map['tablePath'],
        pulumi.decodeString,
      ),
    );
  }
}
