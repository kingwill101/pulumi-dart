// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_logical_table_map_data_transform_tag_column_operation_tag_column_description.dart';

class const DataSetLogicalTableMapDataTransformTagColumnOperationTag({
  /// Description for a column. See `columnDescription` Block below.
  final pulumi.Input<
    DataSetLogicalTableMapDataTransformTagColumnOperationTagColumnDescription?
  >?
  columnDescription,

  /// Geospatial role for a column. Valid values are `COUNTRY`, `STATE`, `COUNTY`, `CITY`, `POSTCODE`, `LONGITUDE`, and `LATITUDE`.
  final pulumi.Input<String?>? columnGeographicRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columnDescription':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapDataTransformTagColumnOperationTagColumnDescription,
            Map<String, dynamic>
          >(columnDescription, (value) => value.toMap()),
      'columnGeographicRole': ?columnGeographicRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columnDescription: pulumi.decodeOptionalObjectInput(
        map['columnDescription'],
        DataSetLogicalTableMapDataTransformTagColumnOperationTagColumnDescription
            .fromMap,
      ),
      columnGeographicRole: pulumi.decodeOptionalInput(
        map['columnGeographicRole'],
        pulumi.decodeString,
      ),
    );
  }
}
