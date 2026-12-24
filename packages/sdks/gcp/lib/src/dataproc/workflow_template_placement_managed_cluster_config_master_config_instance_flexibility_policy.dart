// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_template_placement_managed_cluster_config_master_config_instance_flexibility_policy_instance_selection_list.dart';
import 'workflow_template_placement_managed_cluster_config_master_config_instance_flexibility_policy_instance_selection_result.dart';

class const WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicy({
  /// Output only. A map of instance names to their machine types.
  final pulumi.Input<Map<String, String>?>? instanceMachineTypes,

  /// List of instance selection options that the group will use when creating new VMs. Structure is documented below.
  final pulumi.Input<
    List<
      WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicyInstanceSelectionList
    >?
  >?
  instanceSelectionLists,

  /// Output only. A list of instance selection results that were successfully allocated. Structure is documented below.
  final pulumi.Input<
    List<
      WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicyInstanceSelectionResult
    >?
  >?
  instanceSelectionResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceMachineTypes': ?instanceMachineTypes,
      'instanceSelectionLists':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicyInstanceSelectionList
            >,
            List<Map<String, dynamic>>
          >(
            instanceSelectionLists,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicyInstanceSelectionList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceSelectionResults':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicyInstanceSelectionResult
            >,
            List<Map<String, dynamic>>
          >(
            instanceSelectionResults,
            (value) =>
                pulumi.Input.encodeList<
                  WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicyInstanceSelectionResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
          WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicyInstanceSelectionList
              .fromMap,
        ),
      ),
      instanceSelectionResults: pulumi.decodeOptionalInput(
        map['instanceSelectionResults'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkflowTemplatePlacementManagedClusterConfigMasterConfigInstanceFlexibilityPolicyInstanceSelectionResult
              .fromMap,
        ),
      ),
    );
  }
}
