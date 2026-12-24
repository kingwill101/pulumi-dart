// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalabeling_v1beta1_get_instruction_args_doc}
/// Arguments for getInstruction.
/// {@endtemplate}
/// {@macro pulumi_datalabeling_v1beta1_get_instruction_args_doc}
class const GetInstructionArgs({
  required final pulumi.Input<String> instructionId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instructionId': instructionId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instructionId: pulumi.decodeInput(
        map['instructionId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
