// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_organization_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_inventory_filter.dart';
import 'v2_policy_orchestrator_for_organization_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource.dart';

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroup({
  /// List of inventory filters for the resource group.
  /// The resources in this resource group are applied to the target VM if it
  /// satisfies at least one of the following inventory filters.
  /// For example, to apply this resource group to VMs running either `RHEL` or
  /// `CentOS` operating systems, specify 2 items for the list with following
  /// values:
  /// inventory_filters[0].os_short_name='rhel' and
  /// inventory_filters[1].os_short_name='centos'
  /// If the list is empty, this resource group will be applied to the target
  /// VM unconditionally.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupInventoryFilter
    >?
  >?
  inventoryFilters,

  /// Required. List of resources configured for this resource group.
  /// The resources are executed in the exact order specified here.
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResource
    >
  >
  resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inventoryFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupInventoryFilter
            >,
            List<Map<String, dynamic>>
          >(
            inventoryFilters,
            (value) =>
                pulumi.Input.encodeList<
                  V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupInventoryFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          pulumi.Input.mapInputValue<
            List<
              V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResource
            >,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inventoryFilters: pulumi.decodeOptionalInput(
        map['inventoryFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupInventoryFilter
              .fromMap,
        ),
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResource
              .fromMap,
        ),
      ),
    );
  }
}
