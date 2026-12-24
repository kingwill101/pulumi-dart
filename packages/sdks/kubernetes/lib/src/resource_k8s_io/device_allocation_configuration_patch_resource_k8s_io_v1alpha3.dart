// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'opaque_device_configuration_patch_resource_k8s_io_v1alpha3.dart';

/// DeviceAllocationConfiguration gets embedded in an AllocationResult.
class const DeviceAllocationConfigurationPatchResourceK8sIoV1alpha3({
  /// Opaque provides driver-specific configuration parameters.
  final pulumi.Input<OpaqueDeviceConfigurationPatchResourceK8sIoV1alpha3?>?
  opaque,

  /// Requests lists the names of requests where the configuration applies. If empty, its applies to all requests.
  final pulumi.Input<List<String>?>? requests,

  /// Source records whether the configuration comes from a class and thus is not something that a normal user would have been able to set or from a claim.
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'opaque':
          ?pulumi.Input.mapOptionalInputValue<
            OpaqueDeviceConfigurationPatchResourceK8sIoV1alpha3,
            Map<String, dynamic>
          >(opaque, (value) => value.toMap()),
      'requests': ?requests,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      opaque: pulumi.decodeOptionalObjectInput(
        map['opaque'],
        OpaqueDeviceConfigurationPatchResourceK8sIoV1alpha3.fromMap,
      ),
      requests: pulumi.decodeOptionalInput(
        map['requests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
