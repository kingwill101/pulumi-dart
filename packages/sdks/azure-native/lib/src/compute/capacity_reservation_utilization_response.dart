// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_read_only_response.dart';

/// Represents the capacity reservation utilization in terms of resources allocated.
class const CapacityReservationUtilizationResponse({
  /// The value provides the current capacity of the VM size which was reserved successfully and for which the customer is getting billed. Minimum api-version: 2022-08-01.
  required final pulumi.Input<int> currentCapacity,

  /// A list of all virtual machines resource ids allocated against the capacity reservation.
  required final pulumi.Input<List<SubResourceReadOnlyResponse>>
  virtualMachinesAllocated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentCapacity': currentCapacity,
      'virtualMachinesAllocated':
          pulumi.Input.mapInputValue<
            List<SubResourceReadOnlyResponse>,
            List<Map<String, dynamic>>
          >(
            virtualMachinesAllocated,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceReadOnlyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentCapacity: pulumi.decodeInput(
        map['currentCapacity'],
        pulumi.decodeInt,
      ),
      virtualMachinesAllocated: pulumi.decodeInput(
        map['virtualMachinesAllocated'],
        (value) =>
            pulumi.decodeObjectList(value, SubResourceReadOnlyResponse.fromMap),
      ),
    );
  }
}
