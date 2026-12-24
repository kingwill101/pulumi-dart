// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_cloud_management_cluster_autoscaling_settings_autoscaling_policy_consumed_memory_thresholds.dart';
import 'private_cloud_management_cluster_autoscaling_settings_autoscaling_policy_cpu_thresholds.dart';
import 'private_cloud_management_cluster_autoscaling_settings_autoscaling_policy_storage_thresholds.dart';

class const PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicy({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> autoscalePolicyId,

  /// Utilization thresholds pertaining to amount of consumed memory.
  /// Structure is documented below.
  final pulumi.Input<
    PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicyConsumedMemoryThresholds?
  >?
  consumedMemoryThresholds,

  /// Utilization thresholds pertaining to CPU utilization.
  /// Structure is documented below.
  final pulumi.Input<
    PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicyCpuThresholds?
  >?
  cpuThresholds,

  /// The canonical identifier of the node type to add or remove.
  required final pulumi.Input<String> nodeTypeId,

  /// Number of nodes to add to a cluster during a scale-out operation.
  /// Must be divisible by 2 for stretched clusters.
  required final pulumi.Input<int> scaleOutSize,

  /// Utilization thresholds pertaining to amount of consumed storage.
  /// Structure is documented below.
  final pulumi.Input<
    PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicyStorageThresholds?
  >?
  storageThresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalePolicyId': autoscalePolicyId,
      'consumedMemoryThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicyConsumedMemoryThresholds,
            Map<String, dynamic>
          >(consumedMemoryThresholds, (value) => value.toMap()),
      'cpuThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicyCpuThresholds,
            Map<String, dynamic>
          >(cpuThresholds, (value) => value.toMap()),
      'nodeTypeId': nodeTypeId,
      'scaleOutSize': scaleOutSize,
      'storageThresholds':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicyStorageThresholds,
            Map<String, dynamic>
          >(storageThresholds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalePolicyId: pulumi.decodeInput(
        map['autoscalePolicyId'],
        pulumi.decodeString,
      ),
      consumedMemoryThresholds: pulumi.decodeOptionalObjectInput(
        map['consumedMemoryThresholds'],
        PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicyConsumedMemoryThresholds
            .fromMap,
      ),
      cpuThresholds: pulumi.decodeOptionalObjectInput(
        map['cpuThresholds'],
        PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicyCpuThresholds
            .fromMap,
      ),
      nodeTypeId: pulumi.decodeInput(map['nodeTypeId'], pulumi.decodeString),
      scaleOutSize: pulumi.decodeInput(map['scaleOutSize'], pulumi.decodeInt),
      storageThresholds: pulumi.decodeOptionalObjectInput(
        map['storageThresholds'],
        PrivateCloudManagementClusterAutoscalingSettingsAutoscalingPolicyStorageThresholds
            .fromMap,
      ),
    );
  }
}
