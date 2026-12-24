// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_resource_status_specific_skuallocation_response_compute_beta.dart';

/// [Output Only] Contains output only fields.
class const AllocationResourceStatusResponseComputeBeta({
  /// Allocation Properties of this reservation.
  required final pulumi.Input<
    AllocationResourceStatusSpecificSKUAllocationResponseComputeBeta
  >
  specificSkuAllocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specificSkuAllocation':
          pulumi.Input.mapInputValue<
            AllocationResourceStatusSpecificSKUAllocationResponseComputeBeta,
            Map<String, dynamic>
          >(specificSkuAllocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specificSkuAllocation: pulumi.decodeObjectInput(
        map['specificSkuAllocation'],
        AllocationResourceStatusSpecificSKUAllocationResponseComputeBeta
            .fromMap,
      ),
    );
  }
}
