// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_parallel_config_step_custom_action_lambda_config_lambda.dart';
import 'plan_workflow_step_parallel_config_step_custom_action_lambda_config_ungraceful.dart';

class const PlanWorkflowStepParallelConfigStepCustomActionLambdaConfig({
  /// Lambda function configuration. See `lambda` Block for details.
  final pulumi.Input<
    List<PlanWorkflowStepParallelConfigStepCustomActionLambdaConfigLambda>?
  >?
  lambdas,

  /// Region where the Lambda function should run. Valid values: `activatingRegion`, `deactivatingRegion`.
  required final pulumi.Input<String> regionToRun,

  /// Retry interval in minutes.
  required final pulumi.Input<double> retryIntervalMinutes,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,

  /// Ungraceful behavior configuration. See `workflow.step.custom_action_lambda_config.ungraceful` Block for details.
  final pulumi.Input<
    List<PlanWorkflowStepParallelConfigStepCustomActionLambdaConfigUngraceful>?
  >?
  ungracefuls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambdas':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepCustomActionLambdaConfigLambda
            >,
            List<Map<String, dynamic>>
          >(
            lambdas,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepCustomActionLambdaConfigLambda,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regionToRun': regionToRun,
      'retryIntervalMinutes': retryIntervalMinutes,
      'timeoutMinutes': ?timeoutMinutes,
      'ungracefuls':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepCustomActionLambdaConfigUngraceful
            >,
            List<Map<String, dynamic>>
          >(
            ungracefuls,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepCustomActionLambdaConfigUngraceful,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdas: pulumi.decodeOptionalInput(
        map['lambdas'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepCustomActionLambdaConfigLambda
              .fromMap,
        ),
      ),
      regionToRun: pulumi.decodeInput(map['regionToRun'], pulumi.decodeString),
      retryIntervalMinutes: pulumi.decodeInput(
        map['retryIntervalMinutes'],
        pulumi.decodeNumber,
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
      ungracefuls: pulumi.decodeOptionalInput(
        map['ungracefuls'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepCustomActionLambdaConfigUngraceful
              .fromMap,
        ),
      ),
    );
  }
}
