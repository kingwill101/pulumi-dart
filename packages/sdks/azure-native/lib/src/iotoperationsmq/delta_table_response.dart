// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delta_table_schema_response.dart';

/// Delta table properties
class const DeltaTableResponse({
  /// Schema list supported.
  required final pulumi.Input<List<DeltaTableSchemaResponse>> schema,

  /// Delta table name.
  required final pulumi.Input<String> tableName,

  /// Delta table path.
  final pulumi.Input<String?>? tablePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'schema':
          pulumi.Input.mapInputValue<
            List<DeltaTableSchemaResponse>,
            List<Map<String, dynamic>>
          >(
            schema,
            (value) =>
                pulumi.Input.encodeList<
                  DeltaTableSchemaResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tableName': tableName,
      'tablePath': ?tablePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schema: pulumi.decodeInput(
        map['schema'],
        (value) =>
            pulumi.decodeObjectList(value, DeltaTableSchemaResponse.fromMap),
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      tablePath: pulumi.decodeOptionalInput(
        map['tablePath'],
        pulumi.decodeString,
      ),
    );
  }
}
