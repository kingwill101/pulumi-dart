// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_logical_table_map_source_join_instruction.dart';

class const DataSetLogicalTableMapSource({
  /// ARN of the parent data set.
  final pulumi.Input<String?>? dataSetArn,

  /// Result of a join of two logical tables. See `joinInstruction` Block below.
  final pulumi.Input<DataSetLogicalTableMapSourceJoinInstruction?>?
  joinInstruction,

  /// Physical table ID.
  final pulumi.Input<String?>? physicalTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSetArn': ?dataSetArn,
      'joinInstruction':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapSourceJoinInstruction,
            Map<String, dynamic>
          >(joinInstruction, (value) => value.toMap()),
      'physicalTableId': ?physicalTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSetArn: pulumi.decodeOptionalInput(
        map['dataSetArn'],
        pulumi.decodeString,
      ),
      joinInstruction: pulumi.decodeOptionalObjectInput(
        map['joinInstruction'],
        DataSetLogicalTableMapSourceJoinInstruction.fromMap,
      ),
      physicalTableId: pulumi.decodeOptionalInput(
        map['physicalTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
