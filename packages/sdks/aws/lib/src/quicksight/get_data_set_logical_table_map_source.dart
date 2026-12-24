// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_logical_table_map_source_join_instruction.dart';

class const GetDataSetLogicalTableMapSource({
  required final pulumi.Input<String> dataSetArn,
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapSourceJoinInstruction>
  >
  joinInstructions,
  required final pulumi.Input<String> physicalTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSetArn': dataSetArn,
      'joinInstructions':
          pulumi.Input.mapInputValue<
            List<GetDataSetLogicalTableMapSourceJoinInstruction>,
            List<Map<String, dynamic>>
          >(
            joinInstructions,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapSourceJoinInstruction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'physicalTableId': physicalTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSetArn: pulumi.decodeInput(map['dataSetArn'], pulumi.decodeString),
      joinInstructions: pulumi.decodeInput(
        map['joinInstructions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapSourceJoinInstruction.fromMap,
        ),
      ),
      physicalTableId: pulumi.decodeInput(
        map['physicalTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
