// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_utilization_metrics.dart';
import 'vmware_vm_details.dart';

/// Utilization information of a single VM.
class const VmUtilizationInfo({
  /// Utilization metrics for this VM.
  final pulumi.Input<VmUtilizationMetrics?>? utilization,

  /// The VM's ID in the source.
  final pulumi.Input<String?>? vmId,

  /// The description of the VM in a Source of type Vmware.
  final pulumi.Input<VmwareVmDetails?>? vmwareVmDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'utilization':
          ?pulumi.Input.mapOptionalInputValue<
            VmUtilizationMetrics,
            Map<String, dynamic>
          >(utilization, (value) => value.toMap()),
      'vmId': ?vmId,
      'vmwareVmDetails':
          ?pulumi.Input.mapOptionalInputValue<
            VmwareVmDetails,
            Map<String, dynamic>
          >(vmwareVmDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      utilization: pulumi.decodeOptionalObjectInput(
        map['utilization'],
        VmUtilizationMetrics.fromMap,
      ),
      vmId: pulumi.decodeOptionalInput(map['vmId'], pulumi.decodeString),
      vmwareVmDetails: pulumi.decodeOptionalObjectInput(
        map['vmwareVmDetails'],
        VmwareVmDetails.fromMap,
      ),
    );
  }
}
