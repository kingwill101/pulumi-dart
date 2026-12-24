// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_logical_table_map_data_transform_tag_column_operation_tag_column_description.dart';

class const GetDataSetLogicalTableMapDataTransformTagColumnOperationTag({
  required final pulumi.Input<
    List<
      GetDataSetLogicalTableMapDataTransformTagColumnOperationTagColumnDescription
    >
  >
  columnDescriptions,
  required final pulumi.Input<String> columnGeographicRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnDescriptions':
          pulumi.Input.mapInputValue<
            List<
              GetDataSetLogicalTableMapDataTransformTagColumnOperationTagColumnDescription
            >,
            List<Map<String, dynamic>>
          >(
            columnDescriptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransformTagColumnOperationTagColumnDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'columnGeographicRole': columnGeographicRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnDescriptions: pulumi.decodeInput(
        map['columnDescriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransformTagColumnOperationTagColumnDescription
              .fromMap,
        ),
      ),
      columnGeographicRole: pulumi.decodeInput(
        map['columnGeographicRole'],
        pulumi.decodeString,
      ),
    );
  }
}
