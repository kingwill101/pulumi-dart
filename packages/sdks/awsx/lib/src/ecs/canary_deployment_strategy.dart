// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_failure_action.dart';
import 'progressive_lambda_hook.dart';
import 'progressive_pause_hook.dart';

class const CanaryDeploymentStrategy({
  /// Number of minutes to keep the previous service revision running after all production traffic
  /// has shifted to the new revision. This is separate from the canary observation period or the
  /// waits between linear traffic increments.
  ///
  /// Valid range: 0-1440 minutes.
  required final pulumi.Input<double> bakeTimeMinutes,

  /// Number of minutes to observe the canary before shifting the remaining production traffic to the
  /// new revision. Valid range: 0-1440 minutes (24 hours).
  ///
  /// Default - AWS default of 10 minutes
  final pulumi.Input<double?>? canaryBakeTimeMinutes,

  /// Initial percentage of production traffic sent to the new service revision during the canary
  /// phase. Valid values are multiples of 0.1 from 0.1 to 100.0.
  ///
  /// Default - AWS default of 5.0
  final pulumi.Input<double?>? canaryPercent,

  /// Action taken when the deployment circuit breaker detects a failed deployment. The circuit
  /// breaker is always enabled.
  ///
  /// ROLLBACK restores the last successful completed deployment when one is available. STOP marks
  /// the deployment as failed without automatic rollback.
  ///
  /// Default - DeploymentFailureAction.ROLLBACK
  final pulumi.Input<DeploymentFailureAction?>? failureAction,

  /// Lambda functions invoked at selected deployment stages.
  ///
  /// Lambda and pause hooks at the same stage run in parallel. All must complete before the
  /// deployment proceeds.
  ///
  /// Default - No Lambda hooks.
  final pulumi.Input<List<ProgressiveLambdaHook>?>? lambdaHooks,

  /// Pauses at selected deployment stages for external approval or validation. To continue the
  /// deployment an external workflow has to call ContinueServiceDeployment with the deployment ARN,
  /// the pause hookId, and CONTINUE or ROLLBACK.
  ///
  /// If no ContinueServiceDeployment is received before the timeout then the timeoutAction is
  /// performed.
  ///
  /// Default - No pause hooks.
  final pulumi.Input<List<ProgressivePauseHook>?>? pauseHooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bakeTimeMinutes': bakeTimeMinutes,
      'canaryBakeTimeMinutes': ?canaryBakeTimeMinutes,
      'canaryPercent': ?canaryPercent,
      'failureAction':
          ?pulumi.Input.mapOptionalInputValue<DeploymentFailureAction, String>(
            failureAction,
            (value) => value.wireValue,
          ),
      'lambdaHooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProgressiveLambdaHook>,
            List<Map<String, dynamic>>
          >(
            lambdaHooks,
            (value) =>
                pulumi.Input.encodeList<
                  ProgressiveLambdaHook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pauseHooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProgressivePauseHook>,
            List<Map<String, dynamic>>
          >(
            pauseHooks,
            (value) =>
                pulumi.Input.encodeList<
                  ProgressivePauseHook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bakeTimeMinutes: pulumi.decodeInput(
        map['bakeTimeMinutes'],
        pulumi.decodeNumber,
      ),
      canaryBakeTimeMinutes: pulumi.decodeOptionalInput(
        map['canaryBakeTimeMinutes'],
        pulumi.decodeNumber,
      ),
      canaryPercent: pulumi.decodeOptionalInput(
        map['canaryPercent'],
        pulumi.decodeNumber,
      ),
      failureAction: pulumi.decodeEnumOptionalInput(
        map['failureAction'],
        DeploymentFailureAction.fromValue,
      ),
      lambdaHooks: pulumi.decodeOptionalInput(
        map['lambdaHooks'],
        (value) =>
            pulumi.decodeObjectList(value, ProgressiveLambdaHook.fromMap),
      ),
      pauseHooks: pulumi.decodeOptionalInput(
        map['pauseHooks'],
        (value) => pulumi.decodeObjectList(value, ProgressivePauseHook.fromMap),
      ),
    );
  }
}
