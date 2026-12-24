// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_logical_table_map_data_transform_tag_column_operation_tag.dart';

class const GetDataSetLogicalTableMapDataTransformTagColumnOperation({
  required final pulumi.Input<String> columnName,
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapDataTransformTagColumnOperationTag>
  >
  tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'tags':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapDataTransformTagColumnOperationTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransformTagColumnOperationTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnName: pulumi.decodeInput(map['columnName'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransformTagColumnOperationTag.fromMap,
        ),
      ),
    );
  }
}
