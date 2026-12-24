// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_set_logical_table_map_source_join_instruction_left_join_key_property.dart';
import 'get_data_set_logical_table_map_source_join_instruction_right_join_key_property.dart';

class const GetDataSetLogicalTableMapSourceJoinInstruction({
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapSourceJoinInstructionLeftJoinKeyProperty>
  >
  leftJoinKeyProperties,
  required final pulumi.Input<String> leftOperand,
  required final pulumi.Input<String> onClause,
  required final pulumi.Input<
    List<GetDataSetLogicalTableMapSourceJoinInstructionRightJoinKeyProperty>
  >
  rightJoinKeyProperties,
  required final pulumi.Input<String> rightOperand,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'leftJoinKeyProperties':
          pulumi.Input.mapInputValue<
            List<
              GetDataSetLogicalTableMapSourceJoinInstructionLeftJoinKeyProperty
            >,
            List<Map<String, dynamic>>
          >(
            leftJoinKeyProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapSourceJoinInstructionLeftJoinKeyProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'leftOperand': leftOperand,
      'onClause': onClause,
      'rightJoinKeyProperties':
          pulumi.Input.mapInputValue<
            List<
              GetDataSetLogicalTableMapSourceJoinInstructionRightJoinKeyProperty
            >,
            List<Map<String, dynamic>>
          >(
            rightJoinKeyProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataSetLogicalTableMapSourceJoinInstructionRightJoinKeyProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rightOperand': rightOperand,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      leftJoinKeyProperties: pulumi.decodeInput(
        map['leftJoinKeyProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapSourceJoinInstructionLeftJoinKeyProperty
              .fromMap,
        ),
      ),
      leftOperand: pulumi.decodeInput(map['leftOperand'], pulumi.decodeString),
      onClause: pulumi.decodeInput(map['onClause'], pulumi.decodeString),
      rightJoinKeyProperties: pulumi.decodeInput(
        map['rightJoinKeyProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataSetLogicalTableMapSourceJoinInstructionRightJoinKeyProperty
              .fromMap,
        ),
      ),
      rightOperand: pulumi.decodeInput(
        map['rightOperand'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
