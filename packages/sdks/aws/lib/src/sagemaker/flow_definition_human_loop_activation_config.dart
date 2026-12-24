// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_definition_human_loop_activation_config_human_loop_activation_conditions_config.dart';

class const FlowDefinitionHumanLoopActivationConfig({
  /// defines under what conditions SageMaker AI creates a human loop. See Human Loop Activation Conditions Config details below.
  final pulumi.Input<
    FlowDefinitionHumanLoopActivationConfigHumanLoopActivationConditionsConfig?
  >?
  humanLoopActivationConditionsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'humanLoopActivationConditionsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDefinitionHumanLoopActivationConfigHumanLoopActivationConditionsConfig,
            Map<String, dynamic>
          >(humanLoopActivationConditionsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      humanLoopActivationConditionsConfig: pulumi.decodeOptionalObjectInput(
        map['humanLoopActivationConditionsConfig'],
        FlowDefinitionHumanLoopActivationConfigHumanLoopActivationConditionsConfig
            .fromMap,
      ),
    );
  }
}
