// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_claim_parameters_reference_patch_resource_k8s_io_v1alpha2.dart';

/// ResourceClaimSpec defines how a resource is to be allocated.
class const ResourceClaimSpecPatchResourceK8sIoV1alpha2({
  /// Allocation can start immediately or when a Pod wants to use the resource. "WaitForFirstConsumer" is the default.
  final pulumi.Input<String?>? allocationMode,

  /// ParametersRef references a separate object with arbitrary parameters that will be used by the driver when allocating a resource for the claim.
  ///
  /// The object must be in the same namespace as the ResourceClaim.
  final pulumi.Input<
    ResourceClaimParametersReferencePatchResourceK8sIoV1alpha2?
  >?
  parametersRef,

  /// ResourceClassName references the driver and additional parameters via the name of a ResourceClass that was created as part of the driver deployment.
  final pulumi.Input<String?>? resourceClassName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationMode': ?allocationMode,
      'parametersRef':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceClaimParametersReferencePatchResourceK8sIoV1alpha2,
            Map<String, dynamic>
          >(parametersRef, (value) => value.toMap()),
      'resourceClassName': ?resourceClassName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationMode: pulumi.decodeOptionalInput(
        map['allocationMode'],
        pulumi.decodeString,
      ),
      parametersRef: pulumi.decodeOptionalObjectInput(
        map['parametersRef'],
        ResourceClaimParametersReferencePatchResourceK8sIoV1alpha2.fromMap,
      ),
      resourceClassName: pulumi.decodeOptionalInput(
        map['resourceClassName'],
        pulumi.decodeString,
      ),
    );
  }
}
