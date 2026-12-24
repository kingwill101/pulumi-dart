// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_logical_table_map_data_transform.dart';
import 'data_set_logical_table_map_source.dart';

class const DataSetLogicalTableMap({
  /// Display name for the logical table.
  required final pulumi.Input<String> alias,

  /// Transform operations that act on this logical table. For this structure to be valid, only one of the attributes can be non-null. See `dataTransforms` Block below.
  final pulumi.Input<List<DataSetLogicalTableMapDataTransform>?>?
  dataTransforms,

  /// Key of the logical table map.
  required final pulumi.Input<String> logicalTableMapId,

  /// Source of this logical table. See `source` Block below.
  required final pulumi.Input<DataSetLogicalTableMapSource> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'dataTransforms':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataSetLogicalTableMapDataTransform>,
            List<Map<String, dynamic>>
          >(
            dataTransforms,
            (value) =>
                pulumi.Input.encodeList<
                  DataSetLogicalTableMapDataTransform,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logicalTableMapId': logicalTableMapId,
      'source':
          pulumi.Input.mapInputValue<
            DataSetLogicalTableMapSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      dataTransforms: pulumi.decodeOptionalInput(
        map['dataTransforms'],
        (value) => pulumi.decodeObjectList(
          value,
          DataSetLogicalTableMapDataTransform.fromMap,
        ),
      ),
      logicalTableMapId: pulumi.decodeInput(
        map['logicalTableMapId'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeObjectInput(
        map['source'],
        DataSetLogicalTableMapSource.fromMap,
      ),
    );
  }
}
