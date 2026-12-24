// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_private_cloud_management_cluster_autoscaling_setting_autoscaling_policy_consumed_memory_threshold.dart';
import 'get_private_cloud_management_cluster_autoscaling_setting_autoscaling_policy_cpu_threshold.dart';
import 'get_private_cloud_management_cluster_autoscaling_setting_autoscaling_policy_storage_threshold.dart';

class const GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicy({
  required final pulumi.Input<String> autoscalePolicyId,

  /// Utilization thresholds pertaining to amount of consumed memory.
  required final pulumi.Input<
    List<
      GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyConsumedMemoryThreshold
    >
  >
  consumedMemoryThresholds,

  /// Utilization thresholds pertaining to CPU utilization.
  required final pulumi.Input<
    List<
      GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyCpuThreshold
    >
  >
  cpuThresholds,

  /// The canonical identifier of the node type to add or remove.
  required final pulumi.Input<String> nodeTypeId,

  /// Number of nodes to add to a cluster during a scale-out operation.
  /// Must be divisible by 2 for stretched clusters.
  required final pulumi.Input<int> scaleOutSize,

  /// Utilization thresholds pertaining to amount of consumed storage.
  required final pulumi.Input<
    List<
      GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyStorageThreshold
    >
  >
  storageThresholds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalePolicyId': autoscalePolicyId,
      'consumedMemoryThresholds':
          pulumi.Input.mapInputValue<
            List<
              GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyConsumedMemoryThreshold
            >,
            List<Map<String, dynamic>>
          >(
            consumedMemoryThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyConsumedMemoryThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cpuThresholds':
          pulumi.Input.mapInputValue<
            List<
              GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyCpuThreshold
            >,
            List<Map<String, dynamic>>
          >(
            cpuThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyCpuThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeTypeId': nodeTypeId,
      'scaleOutSize': scaleOutSize,
      'storageThresholds':
          pulumi.Input.mapInputValue<
            List<
              GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyStorageThreshold
            >,
            List<Map<String, dynamic>>
          >(
            storageThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyStorageThreshold,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalePolicyId: pulumi.decodeInput(
        map['autoscalePolicyId'],
        pulumi.decodeString,
      ),
      consumedMemoryThresholds: pulumi.decodeInput(
        map['consumedMemoryThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyConsumedMemoryThreshold
              .fromMap,
        ),
      ),
      cpuThresholds: pulumi.decodeInput(
        map['cpuThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyCpuThreshold
              .fromMap,
        ),
      ),
      nodeTypeId: pulumi.decodeInput(map['nodeTypeId'], pulumi.decodeString),
      scaleOutSize: pulumi.decodeInput(map['scaleOutSize'], pulumi.decodeInt),
      storageThresholds: pulumi.decodeInput(
        map['storageThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPrivateCloudManagementClusterAutoscalingSettingAutoscalingPolicyStorageThreshold
              .fromMap,
        ),
      ),
    );
  }
}
