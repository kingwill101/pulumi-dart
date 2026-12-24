// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EvaluationJobEvaluationConfigHumanHumanWorkflowConfig({
  /// ARN of the Amazon SageMaker AI flow definition.
  required final pulumi.Input<String> flowDefinitionArn,

  /// Instructions for the flow definition.
  final pulumi.Input<String?>? instructions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flowDefinitionArn': flowDefinitionArn,
      'instructions': ?instructions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flowDefinitionArn: pulumi.decodeInput(
        map['flowDefinitionArn'],
        pulumi.decodeString,
      ),
      instructions: pulumi.decodeOptionalInput(
        map['instructions'],
        pulumi.decodeString,
      ),
    );
  }
}
