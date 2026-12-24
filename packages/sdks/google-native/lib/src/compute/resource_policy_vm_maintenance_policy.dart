// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_vm_maintenance_policy_concurrency_control.dart';
import 'resource_policy_vm_maintenance_policy_maintenance_window.dart';

class const ResourcePolicyVmMaintenancePolicy({
  final pulumi.Input<ResourcePolicyVmMaintenancePolicyConcurrencyControl?>?
  concurrencyControlGroup,

  /// Maintenance windows that are applied to VMs covered by this policy.
  final pulumi.Input<ResourcePolicyVmMaintenancePolicyMaintenanceWindow?>?
  maintenanceWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrencyControlGroup':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyVmMaintenancePolicyConcurrencyControl,
            Map<String, dynamic>
          >(concurrencyControlGroup, (value) => value.toMap()),
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePolicyVmMaintenancePolicyMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrencyControlGroup: pulumi.decodeOptionalObjectInput(
        map['concurrencyControlGroup'],
        ResourcePolicyVmMaintenancePolicyConcurrencyControl.fromMap,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        ResourcePolicyVmMaintenancePolicyMaintenanceWindow.fromMap,
      ),
    );
  }
}
