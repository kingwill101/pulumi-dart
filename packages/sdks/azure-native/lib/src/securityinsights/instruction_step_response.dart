// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instruction_step_details_response.dart';

/// Instruction steps to enable the connector.
class const InstructionStepResponse({
  /// Gets or sets the instruction step description.
  final pulumi.Input<String?>? description,

  /// Gets or sets the inner instruction steps details.
  /// For Example: instruction step 1 might contain inner instruction steps: [instruction step 1.1, instruction step 1.2].
  final pulumi.Input<List<InstructionStepResponse>?>? innerSteps,

  /// Gets or sets the instruction step details.
  final pulumi.Input<List<InstructionStepDetailsResponse>?>? instructions,

  /// Gets or sets the instruction step title.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'innerSteps':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstructionStepResponse>,
            List<Map<String, dynamic>>
          >(
            innerSteps,
            (value) =>
                pulumi.Input.encodeList<
                  InstructionStepResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instructions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstructionStepDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            instructions,
            (value) =>
                pulumi.Input.encodeList<
                  InstructionStepDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      innerSteps: pulumi.decodeOptionalInput(
        map['innerSteps'],
        (value) =>
            pulumi.decodeObjectList(value, InstructionStepResponse.fromMap),
      ),
      instructions: pulumi.decodeOptionalInput(
        map['instructions'],
        (value) => pulumi.decodeObjectList(
          value,
          InstructionStepDetailsResponse.fromMap,
        ),
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
