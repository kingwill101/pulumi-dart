// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_logical_table_map_data_transform_cast_column_type_operation.dart';
import 'get_data_set_logical_table_map_data_transform_create_columns_operation.dart';
import 'get_data_set_logical_table_map_data_transform_filter_operation.dart';
import 'get_data_set_logical_table_map_data_transform_project_operation.dart';
import 'get_data_set_logical_table_map_data_transform_rename_column_operation.dart';
import 'get_data_set_logical_table_map_data_transform_tag_column_operation.dart';
import 'get_data_set_logical_table_map_data_transform_untag_column_operation.dart';

class const GetDataSetLogicalTableMapDataTransform({
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapDataTransformCastColumnTypeOperation>
  >
  castColumnTypeOperations,
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapDataTransformCreateColumnsOperation>
  >
  createColumnsOperations,
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapDataTransformFilterOperation>
  >
  filterOperations,
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapDataTransformProjectOperation>
  >
  projectOperations,
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapDataTransformRenameColumnOperation>
  >
  renameColumnOperations,
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapDataTransformTagColumnOperation>
  >
  tagColumnOperations,
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapDataTransformUntagColumnOperation>
  >
  untagColumnOperations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'castColumnTypeOperations':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapDataTransformCastColumnTypeOperation>,
            List<Map<String, dynamic>>
          >(
            castColumnTypeOperations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransformCastColumnTypeOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createColumnsOperations':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapDataTransformCreateColumnsOperation>,
            List<Map<String, dynamic>>
          >(
            createColumnsOperations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransformCreateColumnsOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filterOperations':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapDataTransformFilterOperation>,
            List<Map<String, dynamic>>
          >(
            filterOperations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransformFilterOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'projectOperations':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapDataTransformProjectOperation>,
            List<Map<String, dynamic>>
          >(
            projectOperations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransformProjectOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'renameColumnOperations':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapDataTransformRenameColumnOperation>,
            List<Map<String, dynamic>>
          >(
            renameColumnOperations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransformRenameColumnOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tagColumnOperations':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapDataTransformTagColumnOperation>,
            List<Map<String, dynamic>>
          >(
            tagColumnOperations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransformTagColumnOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'untagColumnOperations':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapDataTransformUntagColumnOperation>,
            List<Map<String, dynamic>>
          >(
            untagColumnOperations,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapDataTransformUntagColumnOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      castColumnTypeOperations: pulumi.decodeInput(
        map['castColumnTypeOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransformCastColumnTypeOperation.fromMap,
        ),
      ),
      createColumnsOperations: pulumi.decodeInput(
        map['createColumnsOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransformCreateColumnsOperation.fromMap,
        ),
      ),
      filterOperations: pulumi.decodeInput(
        map['filterOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransformFilterOperation.fromMap,
        ),
      ),
      projectOperations: pulumi.decodeInput(
        map['projectOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransformProjectOperation.fromMap,
        ),
      ),
      renameColumnOperations: pulumi.decodeInput(
        map['renameColumnOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransformRenameColumnOperation.fromMap,
        ),
      ),
      tagColumnOperations: pulumi.decodeInput(
        map['tagColumnOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransformTagColumnOperation.fromMap,
        ),
      ),
      untagColumnOperations: pulumi.decodeInput(
        map['untagColumnOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapDataTransformUntagColumnOperation.fromMap,
        ),
      ),
    );
  }
}
