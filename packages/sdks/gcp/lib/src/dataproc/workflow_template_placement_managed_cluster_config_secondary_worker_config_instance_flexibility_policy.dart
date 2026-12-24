// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_managed_cluster_config_secondary_worker_config_instance_flexibility_policy_instance_selection_list.dart';
import 'workflow_template_placement_managed_cluster_config_secondary_worker_config_instance_flexibility_policy_instance_selection_result.dart';
import 'workflow_template_placement_managed_cluster_config_secondary_worker_config_instance_flexibility_policy_provisioning_model_mix.dart';

class const WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicy({
  /// Output only. A map of instance names to their machine types.
  final pulumi.Input<Map<String, String>?>? instanceMachineTypes,

  /// List of instance selection options that the group will use when creating new VMs. Structure is documented below.
  final pulumi.Input<
    List<
      WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionList
    >?
  >?
  instanceSelectionLists,

  /// Output only. A list of instance selection results that were successfully allocated. Structure is documented below.
  final pulumi.Input<
    List<
      WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionResult
    >?
  >?
  instanceSelectionResults,

  /// Strategy for provisioning model mix for secondary worker instances. Supported only for `secondaryWorkerConfig`. Structure is documented below.
  final pulumi.Input<
    WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyProvisioningModelMix?
  >?
  provisioningModelMix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceMachineTypes': ?instanceMachineTypes,
      'instanceSelectionLists':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionList
            >,
            List<Map<String, dynamic>>
          >(
            instanceSelectionLists,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceSelectionResults':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionResult
            >,
            List<Map<String, dynamic>>
          >(
            instanceSelectionResults,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningModelMix':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyProvisioningModelMix,
            Map<String, dynamic>
          >(provisioningModelMix, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceMachineTypes: pulumi.decodeOptionalInput(
        map['instanceMachineTypes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      instanceSelectionLists: pulumi.decodeOptionalInput(
        map['instanceSelectionLists'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionList
              .fromMap,
        ),
      ),
      instanceSelectionResults: pulumi.decodeOptionalInput(
        map['instanceSelectionResults'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyInstanceSelectionResult
              .fromMap,
        ),
      ),
      provisioningModelMix: pulumi.decodeOptionalObjectInput(
        map['provisioningModelMix'],
        WorkflowTemplatePlacementManagedClusterConfigSecondaryWorkerConfigInstanceFlexibilityPolicyProvisioningModelMix
            .fromMap,
      ),
    );
  }
}
