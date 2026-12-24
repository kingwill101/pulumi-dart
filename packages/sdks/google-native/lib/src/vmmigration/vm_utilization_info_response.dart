// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vm_utilization_metrics_response.dart';
import 'vmware_vm_details_response.dart';

/// Utilization information of a single VM.
class const VmUtilizationInfoResponse({
  /// Utilization metrics for this VM.
  required final pulumi.Input<VmUtilizationMetricsResponse> utilization,

  /// The VM's ID in the source.
  required final pulumi.Input<String> vmId,

  /// The description of the VM in a Source of type Vmware.
  required final pulumi.Input<VmwareVmDetailsResponse> vmwareVmDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'utilization':
          pulumi.Input.mapInputValue<
            VmUtilizationMetricsResponse,
            Map<String, dynamic>
          >(utilization, (value) => value.toMap()),
      'vmId': vmId,
      'vmwareVmDetails':
          pulumi.Input.mapInputValue<
            VmwareVmDetailsResponse,
            Map<String, dynamic>
          >(vmwareVmDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      utilization: pulumi.decodeObjectInput(
        map['utilization'],
        VmUtilizationMetricsResponse.fromMap,
      ),
      vmId: pulumi.decodeInput(map['vmId'], pulumi.decodeString),
      vmwareVmDetails: pulumi.decodeObjectInput(
        map['vmwareVmDetails'],
        VmwareVmDetailsResponse.fromMap,
      ),
    );
  }
}
