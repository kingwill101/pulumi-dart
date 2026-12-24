// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_logical_table_map_data_transform_cast_column_type_operation.dart';
import 'data_set_logical_table_map_data_transform_create_columns_operation.dart';
import 'data_set_logical_table_map_data_transform_filter_operation.dart';
import 'data_set_logical_table_map_data_transform_project_operation.dart';
import 'data_set_logical_table_map_data_transform_rename_column_operation.dart';
import 'data_set_logical_table_map_data_transform_tag_column_operation.dart';
import 'data_set_logical_table_map_data_transform_untag_column_operation.dart';

class const DataSetLogicalTableMapDataTransform({
  /// Transform operation that casts a column to a different type. See `castColumnTypeOperation` Block below.
  final pulumi.Input<
    DataSetLogicalTableMapDataTransformCastColumnTypeOperation?
  >?
  castColumnTypeOperation,

  /// Operation that creates calculated columns. Columns created in one such operation form a lexical closure. See `createColumnsOperation` Block below.
  final pulumi.Input<
    DataSetLogicalTableMapDataTransformCreateColumnsOperation?
  >?
  createColumnsOperation,

  /// Operation that filters rows based on some condition. See `filterOperation` Block below.
  final pulumi.Input<DataSetLogicalTableMapDataTransformFilterOperation?>?
  filterOperation,

  /// Operation that projects columns. Operations that come after a projection can only refer to projected columns. See `projectOperation` Block below.
  final pulumi.Input<DataSetLogicalTableMapDataTransformProjectOperation?>?
  projectOperation,

  /// Operation that renames a column. See `renameColumnOperation` Block below.
  final pulumi.Input<DataSetLogicalTableMapDataTransformRenameColumnOperation?>?
  renameColumnOperation,

  /// Operation that tags a column with additional information. See `tagColumnOperation` Block below.
  final pulumi.Input<DataSetLogicalTableMapDataTransformTagColumnOperation?>?
  tagColumnOperation,

  /// Transform operation that removes tags associated with a column. See `untagColumnOperation` Block below.
  final pulumi.Input<DataSetLogicalTableMapDataTransformUntagColumnOperation?>?
  untagColumnOperation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'castColumnTypeOperation':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapDataTransformCastColumnTypeOperation,
            Map<String, dynamic>
          >(castColumnTypeOperation, (value) => value.toMap()),
      'createColumnsOperation':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapDataTransformCreateColumnsOperation,
            Map<String, dynamic>
          >(createColumnsOperation, (value) => value.toMap()),
      'filterOperation':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapDataTransformFilterOperation,
            Map<String, dynamic>
          >(filterOperation, (value) => value.toMap()),
      'projectOperation':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapDataTransformProjectOperation,
            Map<String, dynamic>
          >(projectOperation, (value) => value.toMap()),
      'renameColumnOperation':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapDataTransformRenameColumnOperation,
            Map<String, dynamic>
          >(renameColumnOperation, (value) => value.toMap()),
      'tagColumnOperation':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapDataTransformTagColumnOperation,
            Map<String, dynamic>
          >(tagColumnOperation, (value) => value.toMap()),
      'untagColumnOperation':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapDataTransformUntagColumnOperation,
            Map<String, dynamic>
          >(untagColumnOperation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      castColumnTypeOperation: pulumi.decodeOptionalObjectInput(
        map['castColumnTypeOperation'],
        DataSetLogicalTableMapDataTransformCastColumnTypeOperation.fromMap,
      ),
      createColumnsOperation: pulumi.decodeOptionalObjectInput(
        map['createColumnsOperation'],
        DataSetLogicalTableMapDataTransformCreateColumnsOperation.fromMap,
      ),
      filterOperation: pulumi.decodeOptionalObjectInput(
        map['filterOperation'],
        DataSetLogicalTableMapDataTransformFilterOperation.fromMap,
      ),
      projectOperation: pulumi.decodeOptionalObjectInput(
        map['projectOperation'],
        DataSetLogicalTableMapDataTransformProjectOperation.fromMap,
      ),
      renameColumnOperation: pulumi.decodeOptionalObjectInput(
        map['renameColumnOperation'],
        DataSetLogicalTableMapDataTransformRenameColumnOperation.fromMap,
      ),
      tagColumnOperation: pulumi.decodeOptionalObjectInput(
        map['tagColumnOperation'],
        DataSetLogicalTableMapDataTransformTagColumnOperation.fromMap,
      ),
      untagColumnOperation: pulumi.decodeOptionalObjectInput(
        map['untagColumnOperation'],
        DataSetLogicalTableMapDataTransformUntagColumnOperation.fromMap,
      ),
    );
  }
}
