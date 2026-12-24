// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column_definition_response.dart';

/// Declaration of a custom stream.
class const StreamDeclarationResponse({
  /// List of columns used by data in this stream.
  final pulumi.Input<List<ColumnDefinitionResponse>?>? columns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<ColumnDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  ColumnDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) =>
            pulumi.decodeObjectList(value, ColumnDefinitionResponse.fromMap),
      ),
    );
  }
}
