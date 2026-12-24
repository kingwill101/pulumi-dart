// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_failure_action.dart';
import 'rolling_lambda_hook.dart';
import 'rolling_pause_hook.dart';

class const RollingDeploymentStrategy({
  /// Action taken when the deployment circuit breaker detects a failed deployment. The circuit
  /// breaker is always enabled.
  ///
  /// ROLLBACK restores the last successful completed deployment when one is available. STOP marks
  /// the deployment as failed without automatic rollback.
  ///
  /// Default - DeploymentFailureAction.ROLLBACK
  final pulumi.Input<DeploymentFailureAction?>? failureAction,

  /// Lambda functions invoked at PRE_SCALE_UP before rolling replacement tasks start.
  ///
  /// Lambda and pause hooks run in parallel at this stage, and all must complete before tasks start.
  ///
  /// Default - No Lambda hooks.
  final pulumi.Input<List<RollingLambdaHook>?>? lambdaHooks,

  /// Pauses at PRE_SCALE_UP before rolling replacement tasks start. To continue the deployment an
  /// external workflow has to call ContinueServiceDeployment with the deployment ARN, the pause
  /// hookId, and CONTINUE or ROLLBACK.
  ///
  /// If no ContinueServiceDeployment is received before the timeout then the timeoutAction is
  /// performed.
  ///
  /// Default - No pause hooks.
  final pulumi.Input<List<RollingPauseHook>?>? pauseHooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureAction':
          ?pulumi.Input.mapOptionalInputValue<DeploymentFailureAction, String>(
            failureAction,
            (value) => value.wireValue,
          ),
      'lambdaHooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<RollingLambdaHook>,
            List<Map<String, dynamic>>
          >(
            lambdaHooks,
            (value) =>
                pulumi.Input.encodeList<
                  RollingLambdaHook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pauseHooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<RollingPauseHook>,
            List<Map<String, dynamic>>
          >(
            pauseHooks,
            (value) =>
                pulumi.Input.encodeList<RollingPauseHook, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureAction: pulumi.decodeEnumOptionalInput(
        map['failureAction'],
        DeploymentFailureAction.fromValue,
      ),
      lambdaHooks: pulumi.decodeOptionalInput(
        map['lambdaHooks'],
        (value) => pulumi.decodeObjectList(value, RollingLambdaHook.fromMap),
      ),
      pauseHooks: pulumi.decodeOptionalInput(
        map['pauseHooks'],
        (value) => pulumi.decodeObjectList(value, RollingPauseHook.fromMap),
      ),
    );
  }
}
