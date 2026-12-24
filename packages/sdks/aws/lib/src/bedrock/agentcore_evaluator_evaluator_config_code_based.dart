// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_evaluator_evaluator_config_code_based_lambda_config.dart';

class const AgentcoreEvaluatorEvaluatorConfigCodeBased({
  /// Lambda function configuration. See `lambdaConfig` below.
  final pulumi.Input<AgentcoreEvaluatorEvaluatorConfigCodeBasedLambdaConfig?>?
  lambdaConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambdaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreEvaluatorEvaluatorConfigCodeBasedLambdaConfig,
            Map<String, dynamic>
          >(lambdaConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdaConfig: pulumi.decodeOptionalObjectInput(
        map['lambdaConfig'],
        AgentcoreEvaluatorEvaluatorConfigCodeBasedLambdaConfig.fromMap,
      ),
    );
  }
}
