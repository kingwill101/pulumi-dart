// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_logical_table_map_data_transform_tag_column_operation_tag.dart';

class const DataSetLogicalTableMapDataTransformTagColumnOperation({
  /// Column name.
  required final pulumi.Input<String> columnName,

  /// Dataset column tag, currently only used for geospatial type tagging. See `tags` Block below.
  required final pulumi.Input<
    List<DataSetLogicalTableMapDataTransformTagColumnOperationTag>
  >
  tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnName': columnName,
      'tags':
          pulumi.Input.mapInputValue<
            List<DataSetLogicalTableMapDataTransformTagColumnOperationTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetLogicalTableMapDataTransformTagColumnOperationTag,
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
          DataSetLogicalTableMapDataTransformTagColumnOperationTag.fromMap,
        ),
      ),
    );
  }
}
