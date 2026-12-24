// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_collection_rule_stream_declaration_column.dart';

class const GetDataCollectionRuleStreamDeclaration({
  /// One or more `column` blocks as defined above.
  required final pulumi.Input<
    List<GetDataCollectionRuleStreamDeclarationColumn>
  >
  columns,

  /// The name of the custom stream. This name should be unique across all `streamDeclaration` blocks.
  required final pulumi.Input<String> streamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          pulumi.Input.mapInputValue<
            List<GetDataCollectionRuleStreamDeclarationColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataCollectionRuleStreamDeclarationColumn,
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
          GetDataCollectionRuleStreamDeclarationColumn.fromMap,
        ),
      ),
      streamName: pulumi.decodeInput(map['streamName'], pulumi.decodeString),
    );
  }
}
