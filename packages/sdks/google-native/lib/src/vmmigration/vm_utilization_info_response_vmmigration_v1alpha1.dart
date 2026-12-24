// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_utilization_metrics_response_vmmigration_v1alpha1.dart';
import 'vmware_vm_details_response_vmmigration_v1alpha1.dart';

/// Utilization information of a single VM.
class const VmUtilizationInfoResponseVmmigrationV1alpha1({
  /// Utilization metrics for this VM.
  required final pulumi.Input<VmUtilizationMetricsResponseVmmigrationV1alpha1>
  utilization,

  /// The VM's ID in the source.
  required final pulumi.Input<String> vmId,

  /// The description of the VM in a Source of type Vmware.
  required final pulumi.Input<VmwareVmDetailsResponseVmmigrationV1alpha1>
  vmwareVmDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'utilization':
          pulumi.Input.mapInputValue<
            VmUtilizationMetricsResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(utilization, (value) => value.toMap()),
      'vmId': vmId,
      'vmwareVmDetails':
          pulumi.Input.mapInputValue<
            VmwareVmDetailsResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(vmwareVmDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      utilization: pulumi.decodeObjectInput(
        map['utilization'],
        VmUtilizationMetricsResponseVmmigrationV1alpha1.fromMap,
      ),
      vmId: pulumi.decodeInput(map['vmId'], pulumi.decodeString),
      vmwareVmDetails: pulumi.decodeObjectInput(
        map['vmwareVmDetails'],
        VmwareVmDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
    );
  }
}
