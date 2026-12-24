// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_vm_maintenance_policy_concurrency_control_response.dart';
import 'resource_policy_vm_maintenance_policy_maintenance_window_response.dart';

class const ResourcePolicyVmMaintenancePolicyResponse({
  required final pulumi.Input<
    ResourcePolicyVmMaintenancePolicyConcurrencyControlResponse
  >
  concurrencyControlGroup,

  /// Maintenance windows that are applied to VMs covered by this policy.
  required final pulumi.Input<
    ResourcePolicyVmMaintenancePolicyMaintenanceWindowResponse
  >
  maintenanceWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrencyControlGroup':
          pulumi.Input.mapInputValue<
            ResourcePolicyVmMaintenancePolicyConcurrencyControlResponse,
            Map<String, dynamic>
          >(concurrencyControlGroup, (value) => value.toMap()),
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            ResourcePolicyVmMaintenancePolicyMaintenanceWindowResponse,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrencyControlGroup: pulumi.decodeObjectInput(
        map['concurrencyControlGroup'],
        ResourcePolicyVmMaintenancePolicyConcurrencyControlResponse.fromMap,
      ),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        ResourcePolicyVmMaintenancePolicyMaintenanceWindowResponse.fromMap,
      ),
    );
  }
}
