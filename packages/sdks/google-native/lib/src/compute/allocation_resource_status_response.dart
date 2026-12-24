// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_resource_status_specific_skuallocation_response.dart';

/// [Output Only] Contains output only fields.
class const AllocationResourceStatusResponse({
  /// Allocation Properties of this reservation.
  required final pulumi.Input<
    AllocationResourceStatusSpecificSKUAllocationResponse
  >
  specificSkuAllocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specificSkuAllocation':
          pulumi.Input.mapInputValue<
            AllocationResourceStatusSpecificSKUAllocationResponse,
            Map<String, dynamic>
          >(specificSkuAllocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specificSkuAllocation: pulumi.decodeObjectInput(
        map['specificSkuAllocation'],
        AllocationResourceStatusSpecificSKUAllocationResponse.fromMap,
      ),
    );
  }
}
