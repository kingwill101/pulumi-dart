// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowDefinitionHumanLoopActivationConfigHumanLoopActivationConditionsConfig({
  /// A JSON expressing use-case specific conditions declaratively. If any condition is matched, atomic tasks are created against the configured work team. For more information about how to structure the JSON, see [JSON Schema for Human Loop Activation Conditions in Amazon Augmented AI](https://docs.aws.amazon.com/sagemaker/latest/dg/a2i-human-fallback-conditions-json-schema.html).
  required final pulumi.Input<String> humanLoopActivationConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'humanLoopActivationConditions': humanLoopActivationConditions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      humanLoopActivationConditions: pulumi.decodeInput(
        map['humanLoopActivationConditions'],
        pulumi.decodeString,
      ),
    );
  }
}
