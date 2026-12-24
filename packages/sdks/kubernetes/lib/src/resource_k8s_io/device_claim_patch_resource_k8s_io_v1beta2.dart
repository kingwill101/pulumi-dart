// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_claim_configuration_patch_resource_k8s_io_v1beta2.dart';
import 'device_constraint_patch_resource_k8s_io_v1beta2.dart';
import 'device_request_patch_resource_k8s_io_v1beta2.dart';

/// DeviceClaim defines how to request devices with a ResourceClaim.
class const DeviceClaimPatchResourceK8sIoV1beta2({
  /// This field holds configuration for multiple potential drivers which could satisfy requests in this claim. It is ignored while allocating the claim.
  final pulumi.Input<List<DeviceClaimConfigurationPatchResourceK8sIoV1beta2>?>?
  config,

  /// These constraints must be satisfied by the set of devices that get allocated for the claim.
  final pulumi.Input<List<DeviceConstraintPatchResourceK8sIoV1beta2>?>?
  constraints,

  /// Requests represent individual requests for distinct devices which must all be satisfied. If empty, nothing needs to be allocated.
  final pulumi.Input<List<DeviceRequestPatchResourceK8sIoV1beta2>?>? requests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceClaimConfigurationPatchResourceK8sIoV1beta2>,
            List<Map<String, dynamic>>
          >(
            config,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceClaimConfigurationPatchResourceK8sIoV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'constraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceConstraintPatchResourceK8sIoV1beta2>,
            List<Map<String, dynamic>>
          >(
            constraints,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceConstraintPatchResourceK8sIoV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceRequestPatchResourceK8sIoV1beta2>,
            List<Map<String, dynamic>>
          >(
            requests,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceRequestPatchResourceK8sIoV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(
        map['config'],
        (value) => pulumi.decodeObjectList(
          value,
          DeviceClaimConfigurationPatchResourceK8sIoV1beta2.fromMap,
        ),
      ),
      constraints: pulumi.decodeOptionalInput(
        map['constraints'],
        (value) => pulumi.decodeObjectList(
          value,
          DeviceConstraintPatchResourceK8sIoV1beta2.fromMap,
        ),
      ),
      requests: pulumi.decodeOptionalInput(
        map['requests'],
        (value) => pulumi.decodeObjectList(
          value,
          DeviceRequestPatchResourceK8sIoV1beta2.fromMap,
        ),
      ),
    );
  }
}
