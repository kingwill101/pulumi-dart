// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_claim_scheduling_status_patch_resource_k8s_io_v1alpha3.dart';

/// PodSchedulingContextStatus describes where resources for the Pod can be allocated.
class const PodSchedulingContextStatusPatchResourceK8sIoV1alpha3({
  /// ResourceClaims describes resource availability for each pod.spec.resourceClaim entry where the corresponding ResourceClaim uses "WaitForFirstConsumer" allocation mode.
  final pulumi.Input<
    List<ResourceClaimSchedulingStatusPatchResourceK8sIoV1alpha3>?
  >?
  resourceClaims,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceClaimSchedulingStatusPatchResourceK8sIoV1alpha3>,
            List<Map<String, dynamic>>
          >(
            resourceClaims,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceClaimSchedulingStatusPatchResourceK8sIoV1alpha3,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceClaims: pulumi.decodeOptionalInput(
        map['resourceClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceClaimSchedulingStatusPatchResourceK8sIoV1alpha3.fromMap,
        ),
      ),
    );
  }
}
