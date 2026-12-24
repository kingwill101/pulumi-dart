// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column_definition.dart';

/// Declaration of a custom stream.
class const StreamDeclaration({
  /// List of columns used by data in this stream.
  final pulumi.Input<List<ColumnDefinition>?>? columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<ColumnDefinition>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<ColumnDefinition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(value, ColumnDefinition.fromMap),
      ),
    );
  }
}
