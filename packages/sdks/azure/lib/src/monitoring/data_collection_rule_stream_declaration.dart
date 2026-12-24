// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_stream_declaration_column.dart';

class const DataCollectionRuleStreamDeclaration({
  /// One or more `column` blocks as defined above.
  required final pulumi.Input<List<DataCollectionRuleStreamDeclarationColumn>>
  columns,

  /// The name of the custom stream. This name should be unique across all `streamDeclaration` blocks and must begin with a prefix of `Custom-`.
  required final pulumi.Input<String> streamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          pulumi.Input.mapInputValue<
            List<DataCollectionRuleStreamDeclarationColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleStreamDeclarationColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'streamName': streamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleStreamDeclarationColumn.fromMap,
        ),
      ),
      streamName: pulumi.decodeInput(map['streamName'], pulumi.decodeString),
    );
  }
}
