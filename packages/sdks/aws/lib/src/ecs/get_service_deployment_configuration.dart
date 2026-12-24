// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_deployment_configuration_alarm.dart';
import 'get_service_deployment_configuration_canary_configuration.dart';
import 'get_service_deployment_configuration_deployment_circuit_breaker.dart';
import 'get_service_deployment_configuration_lifecycle_hook.dart';
import 'get_service_deployment_configuration_linear_configuration.dart';

class const GetServiceDeploymentConfiguration({
  /// CloudWatch alarms configuration. See `alarms` Block for details.
  required final pulumi.Input<List<GetServiceDeploymentConfigurationAlarm>>
  alarms,

  /// Time to wait after deployment before terminating old tasks
  required final pulumi.Input<String> bakeTimeInMinutes,

  /// Canary deployment configuration. See `canaryConfiguration` Block for details.
  required final pulumi.Input<
    List<GetServiceDeploymentConfigurationCanaryConfiguration>
  >
  canaryConfigurations,

  /// Circuit breaker configuration. See `deploymentCircuitBreaker` Block for details.
  required final pulumi.Input<
    List<GetServiceDeploymentConfigurationDeploymentCircuitBreaker>
  >
  deploymentCircuitBreakers,

  /// Lifecycle hooks for deployments. See `lifecycleHook` Block for details.
  required final pulumi.Input<
    List<GetServiceDeploymentConfigurationLifecycleHook>
  >
  lifecycleHooks,

  /// Linear deployment configuration. See `linearConfiguration` Block for details.
  required final pulumi.Input<
    List<GetServiceDeploymentConfigurationLinearConfiguration>
  >
  linearConfigurations,

  /// Upper limit on tasks during deployment
  required final pulumi.Input<int> maximumPercent,

  /// Lower limit on healthy tasks during deployment
  required final pulumi.Input<int> minimumHealthyPercent,

  /// Deployment strategy (ROLLING, BLUE_GREEN, LINEAR, or CANARY)
  required final pulumi.Input<String> strategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarms':
          pulumi.Input.mapInputValue<
            List<GetServiceDeploymentConfigurationAlarm>,
            List<Map<String, dynamic>>
          >(
            alarms,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceDeploymentConfigurationAlarm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bakeTimeInMinutes': bakeTimeInMinutes,
      'canaryConfigurations':
          pulumi.Input.mapInputValue<
            List<GetServiceDeploymentConfigurationCanaryConfiguration>,
            List<Map<String, dynamic>>
          >(
            canaryConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceDeploymentConfigurationCanaryConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deploymentCircuitBreakers':
          pulumi.Input.mapInputValue<
            List<GetServiceDeploymentConfigurationDeploymentCircuitBreaker>,
            List<Map<String, dynamic>>
          >(
            deploymentCircuitBreakers,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceDeploymentConfigurationDeploymentCircuitBreaker,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleHooks':
          pulumi.Input.mapInputValue<
            List<GetServiceDeploymentConfigurationLifecycleHook>,
            List<Map<String, dynamic>>
          >(
            lifecycleHooks,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceDeploymentConfigurationLifecycleHook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linearConfigurations':
          pulumi.Input.mapInputValue<
            List<GetServiceDeploymentConfigurationLinearConfiguration>,
            List<Map<String, dynamic>>
          >(
            linearConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceDeploymentConfigurationLinearConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maximumPercent': maximumPercent,
      'minimumHealthyPercent': minimumHealthyPercent,
      'strategy': strategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarms: pulumi.decodeInput(
        map['alarms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceDeploymentConfigurationAlarm.fromMap,
        ),
      ),
      bakeTimeInMinutes: pulumi.decodeInput(
        map['bakeTimeInMinutes'],
        pulumi.decodeString,
      ),
      canaryConfigurations: pulumi.decodeInput(
        map['canaryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceDeploymentConfigurationCanaryConfiguration.fromMap,
        ),
      ),
      deploymentCircuitBreakers: pulumi.decodeInput(
        map['deploymentCircuitBreakers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceDeploymentConfigurationDeploymentCircuitBreaker.fromMap,
        ),
      ),
      lifecycleHooks: pulumi.decodeInput(
        map['lifecycleHooks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceDeploymentConfigurationLifecycleHook.fromMap,
        ),
      ),
      linearConfigurations: pulumi.decodeInput(
        map['linearConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceDeploymentConfigurationLinearConfiguration.fromMap,
        ),
      ),
      maximumPercent: pulumi.decodeInput(
        map['maximumPercent'],
        pulumi.decodeInt,
      ),
      minimumHealthyPercent: pulumi.decodeInput(
        map['minimumHealthyPercent'],
        pulumi.decodeInt,
      ),
      strategy: pulumi.decodeInput(map['strategy'], pulumi.decodeString),
    );
  }
}
