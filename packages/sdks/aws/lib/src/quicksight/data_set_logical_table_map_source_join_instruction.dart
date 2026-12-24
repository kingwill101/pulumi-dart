// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_set_logical_table_map_source_join_instruction_left_join_key_properties.dart';
import 'data_set_logical_table_map_source_join_instruction_right_join_key_properties.dart';

class const DataSetLogicalTableMapSourceJoinInstruction({
  /// Join key properties of the left operand. See `leftJoinKeyProperties` Block below.
  final pulumi.Input<
    DataSetLogicalTableMapSourceJoinInstructionLeftJoinKeyProperties?
  >?
  leftJoinKeyProperties,

  /// Operand on the left side of a join.
  required final pulumi.Input<String> leftOperand,

  /// Join instructions provided in the ON clause of a join.
  required final pulumi.Input<String> onClause,

  /// Join key properties of the right operand. See `rightJoinKeyProperties` Block below.
  final pulumi.Input<
    DataSetLogicalTableMapSourceJoinInstructionRightJoinKeyProperties?
  >?
  rightJoinKeyProperties,

  /// Operand on the right side of a join.
  required final pulumi.Input<String> rightOperand,

  /// Type of join. Valid values are `INNER`, `OUTER`, `LEFT`, and `RIGHT`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'leftJoinKeyProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapSourceJoinInstructionLeftJoinKeyProperties,
            Map<String, dynamic>
          >(leftJoinKeyProperties, (value) => value.toMap()),
      'leftOperand': leftOperand,
      'onClause': onClause,
      'rightJoinKeyProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DataSetLogicalTableMapSourceJoinInstructionRightJoinKeyProperties,
            Map<String, dynamic>
          >(rightJoinKeyProperties, (value) => value.toMap()),
      'rightOperand': rightOperand,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      leftJoinKeyProperties: pulumi.decodeOptionalObjectInput(
        map['leftJoinKeyProperties'],
        DataSetLogicalTableMapSourceJoinInstructionLeftJoinKeyProperties
            .fromMap,
      ),
      leftOperand: pulumi.decodeInput(map['leftOperand'], pulumi.decodeString),
      onClause: pulumi.decodeInput(map['onClause'], pulumi.decodeString),
      rightJoinKeyProperties: pulumi.decodeOptionalObjectInput(
        map['rightJoinKeyProperties'],
        DataSetLogicalTableMapSourceJoinInstructionRightJoinKeyProperties
            .fromMap,
      ),
      rightOperand: pulumi.decodeInput(
        map['rightOperand'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
