// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_policy_cpu_utilization_response_compute_beta.dart';
import 'autoscaling_policy_custom_metric_utilization_response_compute_beta.dart';
import 'autoscaling_policy_load_balancing_utilization_response_compute_beta.dart';
import 'autoscaling_policy_scale_down_control_response_compute_beta.dart';
import 'autoscaling_policy_scale_in_control_response_compute_beta.dart';

/// Cloud Autoscaler policy.
class const AutoscalingPolicyResponseComputeBeta({
  /// The number of seconds that your application takes to initialize on a VM instance. This is referred to as the [initialization period](/compute/docs/autoscaler#cool_down_period). Specifying an accurate initialization period improves autoscaler decisions. For example, when scaling out, the autoscaler ignores data from VMs that are still initializing because those VMs might not yet represent normal usage of your application. The default initialization period is 60 seconds. Initialization periods might vary because of numerous factors. We recommend that you test how long your application takes to initialize. To do this, create a VM and time your application's startup process.
  required final pulumi.Input<int> coolDownPeriodSec,

  /// Defines the CPU utilization policy that allows the autoscaler to scale based on the average CPU utilization of a managed instance group.
  required final pulumi.Input<
    AutoscalingPolicyCpuUtilizationResponseComputeBeta
  >
  cpuUtilization,

  /// Configuration parameters of autoscaling based on a custom metric.
  required final pulumi.Input<
    List<AutoscalingPolicyCustomMetricUtilizationResponseComputeBeta>
  >
  customMetricUtilizations,

  /// Configuration parameters of autoscaling based on load balancer.
  required final pulumi.Input<
    AutoscalingPolicyLoadBalancingUtilizationResponseComputeBeta
  >
  loadBalancingUtilization,

  /// The maximum number of instances that the autoscaler can scale out to. This is required when creating or updating an autoscaler. The maximum number of replicas must not be lower than minimal number of replicas.
  required final pulumi.Input<int> maxNumReplicas,

  /// The minimum number of replicas that the autoscaler can scale in to. This cannot be less than 0. If not provided, autoscaler chooses a default value depending on maximum number of instances allowed.
  required final pulumi.Input<int> minNumReplicas,

  /// Defines the operating mode for this policy. The following modes are available: - OFF: Disables the autoscaler but maintains its configuration. - ONLY_SCALE_OUT: Restricts the autoscaler to add VM instances only. - ON: Enables all autoscaler activities according to its policy. For more information, see "Turning off or restricting an autoscaler"
  required final pulumi.Input<String> mode,
  required final pulumi.Input<
    AutoscalingPolicyScaleDownControlResponseComputeBeta
  >
  scaleDownControl,
  required final pulumi.Input<
    AutoscalingPolicyScaleInControlResponseComputeBeta
  >
  scaleInControl,

  /// Scaling schedules defined for an autoscaler. Multiple schedules can be set on an autoscaler, and they can overlap. During overlapping periods the greatest min_required_replicas of all scaling schedules is applied. Up to 128 scaling schedules are allowed.
  required final pulumi.Input<Map<String, String>> scalingSchedules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coolDownPeriodSec': coolDownPeriodSec,
      'cpuUtilization':
          pulumi.Input.mapInputValue<
            AutoscalingPolicyCpuUtilizationResponseComputeBeta,
            Map<String, dynamic>
          >(cpuUtilization, (value) => value.toMap()),
      'customMetricUtilizations':
          pulumi.Input.mapInputValue<
            List<AutoscalingPolicyCustomMetricUtilizationResponseComputeBeta>,
            List<Map<String, dynamic>>
          >(
            customMetricUtilizations,
            (value) =>
                pulumi.Input.encodeList<
                  AutoscalingPolicyCustomMetricUtilizationResponseComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loadBalancingUtilization':
          pulumi.Input.mapInputValue<
            AutoscalingPolicyLoadBalancingUtilizationResponseComputeBeta,
            Map<String, dynamic>
          >(loadBalancingUtilization, (value) => value.toMap()),
      'maxNumReplicas': maxNumReplicas,
      'minNumReplicas': minNumReplicas,
      'mode': mode,
      'scaleDownControl':
          pulumi.Input.mapInputValue<
            AutoscalingPolicyScaleDownControlResponseComputeBeta,
            Map<String, dynamic>
          >(scaleDownControl, (value) => value.toMap()),
      'scaleInControl':
          pulumi.Input.mapInputValue<
            AutoscalingPolicyScaleInControlResponseComputeBeta,
            Map<String, dynamic>
          >(scaleInControl, (value) => value.toMap()),
      'scalingSchedules': scalingSchedules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coolDownPeriodSec: pulumi.decodeInput(
        map['coolDownPeriodSec'],
        pulumi.decodeInt,
      ),
      cpuUtilization: pulumi.decodeObjectInput(
        map['cpuUtilization'],
        AutoscalingPolicyCpuUtilizationResponseComputeBeta.fromMap,
      ),
      customMetricUtilizations: pulumi.decodeInput(
        map['customMetricUtilizations'],
        (value) => pulumi.decodeObjectList(
          value,
          AutoscalingPolicyCustomMetricUtilizationResponseComputeBeta.fromMap,
        ),
      ),
      loadBalancingUtilization: pulumi.decodeObjectInput(
        map['loadBalancingUtilization'],
        AutoscalingPolicyLoadBalancingUtilizationResponseComputeBeta.fromMap,
      ),
      maxNumReplicas: pulumi.decodeInput(
        map['maxNumReplicas'],
        pulumi.decodeInt,
      ),
      minNumReplicas: pulumi.decodeInput(
        map['minNumReplicas'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      scaleDownControl: pulumi.decodeObjectInput(
        map['scaleDownControl'],
        AutoscalingPolicyScaleDownControlResponseComputeBeta.fromMap,
      ),
      scaleInControl: pulumi.decodeObjectInput(
        map['scaleInControl'],
        AutoscalingPolicyScaleInControlResponseComputeBeta.fromMap,
      ),
      scalingSchedules: pulumi.decodeInput(
        map['scalingSchedules'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
