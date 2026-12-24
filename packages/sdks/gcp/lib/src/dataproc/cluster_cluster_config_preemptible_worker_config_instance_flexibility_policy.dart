// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_preemptible_worker_config_instance_flexibility_policy_instance_selection_list.dart';
import 'cluster_cluster_config_preemptible_worker_config_instance_flexibility_policy_instance_selection_result.dart';
import 'cluster_cluster_config_preemptible_worker_config_instance_flexibility_policy_provisioning_model_mix.dart';

class const ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicy({
  /// List of instance selection options that the group will use when creating new VMs.
  final pulumi.Input<
    List<
      ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyInstanceSelectionList
    >?
  >?
  instanceSelectionLists,

  /// A list of instance selection results in the group.
  final pulumi.Input<
    List<
      ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyInstanceSelectionResult
    >?
  >?
  instanceSelectionResults,

  /// Defines how the Group selects the provisioning model to ensure required reliability.
  final pulumi.Input<
    ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyProvisioningModelMix?
  >?
  provisioningModelMix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceSelectionLists':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyInstanceSelectionList
            >,
            List<Map<String, dynamic>>
          >(
            instanceSelectionLists,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyInstanceSelectionList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceSelectionResults':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyInstanceSelectionResult
            >,
            List<Map<String, dynamic>>
          >(
            instanceSelectionResults,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyInstanceSelectionResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningModelMix':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyProvisioningModelMix,
            Map<String, dynamic>
          >(provisioningModelMix, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceSelectionLists: pulumi.decodeOptionalInput(
        map['instanceSelectionLists'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyInstanceSelectionList
              .fromMap,
        ),
      ),
      instanceSelectionResults: pulumi.decodeOptionalInput(
        map['instanceSelectionResults'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyInstanceSelectionResult
              .fromMap,
        ),
      ),
      provisioningModelMix: pulumi.decodeOptionalObjectInput(
        map['provisioningModelMix'],
        ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicyProvisioningModelMix
            .fromMap,
      ),
    );
  }
}
