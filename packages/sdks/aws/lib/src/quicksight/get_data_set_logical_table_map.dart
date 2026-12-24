// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_logical_table_map_data_transform.dart';
import 'get_data_set_logical_table_map_source.dart';

class const GetDataSetLogicalTableMap({
  required final pulumi.Input<String> alias,
  required final pulumi.Input<List<GetDataSetLogicalTableMapDataTransform>>
  dataTransforms,
  required final pulumi.Input<String> logicalTableMapId,
  required final pulumi.Input<List<GetDataSetLogicalTableMapSource>> sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'dataTransforms':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapDataTransform>,
            List<Map<String, dynamic>>
          >(
            dataTransforms,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransform,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logicalTableMapId': logicalTableMapId,
      'sources':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      dataTransforms: pulumi.decodeInput(
        map['dataTransforms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransform.fromMap,
        ),
      ),
      logicalTableMapId: pulumi.decodeInput(
        map['logicalTableMapId'],
        pulumi.decodeString,
      ),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapSource.fromMap,
        ),
      ),
    );
  }
}
