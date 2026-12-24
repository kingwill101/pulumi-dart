// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allocation_result_patch_resource_k8s_io_v1alpha2.dart';
import 'resource_claim_consumer_reference_patch_resource_k8s_io_v1alpha2.dart';

/// ResourceClaimStatus tracks whether the resource has been allocated and what the resulting attributes are.
class const ResourceClaimStatusPatchResourceK8sIoV1alpha2({
  /// Allocation is set by the resource driver once a resource or set of resources has been allocated successfully. If this is not specified, the resources have not been allocated yet.
  final pulumi.Input<AllocationResultPatchResourceK8sIoV1alpha2?>? allocation,

  /// DeallocationRequested indicates that a ResourceClaim is to be deallocated.
  ///
  /// The driver then must deallocate this claim and reset the field together with clearing the Allocation field.
  ///
  /// While DeallocationRequested is set, no new consumers may be added to ReservedFor.
  final pulumi.Input<bool?>? deallocationRequested,

  /// DriverName is a copy of the driver name from the ResourceClass at the time when allocation started.
  final pulumi.Input<String?>? driverName,

  /// ReservedFor indicates which entities are currently allowed to use the claim. A Pod which references a ResourceClaim which is not reserved for that Pod will not be started.
  ///
  /// There can be at most 32 such reservations. This may get increased in the future, but not reduced.
  final pulumi.Input<
    List<ResourceClaimConsumerReferencePatchResourceK8sIoV1alpha2>?
  >?
  reservedFor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocation':
          ?pulumi.Input.mapOptionalInputValue<
            AllocationResultPatchResourceK8sIoV1alpha2,
            Map<String, dynamic>
          >(allocation, (value) => value.toMap()),
      'deallocationRequested': ?deallocationRequested,
      'driverName': ?driverName,
      'reservedFor':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceClaimConsumerReferencePatchResourceK8sIoV1alpha2>,
            List<Map<String, dynamic>>
          >(
            reservedFor,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceClaimConsumerReferencePatchResourceK8sIoV1alpha2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocation: pulumi.decodeOptionalObjectInput(
        map['allocation'],
        AllocationResultPatchResourceK8sIoV1alpha2.fromMap,
      ),
      deallocationRequested: pulumi.decodeOptionalInput(
        map['deallocationRequested'],
        pulumi.decodeBool,
      ),
      driverName: pulumi.decodeOptionalInput(
        map['driverName'],
        pulumi.decodeString,
      ),
      reservedFor: pulumi.decodeOptionalInput(
        map['reservedFor'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceClaimConsumerReferencePatchResourceK8sIoV1alpha2.fromMap,
        ),
      ),
    );
  }
}
