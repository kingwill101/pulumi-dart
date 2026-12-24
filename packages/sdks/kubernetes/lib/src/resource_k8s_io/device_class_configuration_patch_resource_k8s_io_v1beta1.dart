// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'opaque_device_configuration_patch_resource_k8s_io_v1beta1.dart';

/// DeviceClassConfiguration is used in DeviceClass.
class const DeviceClassConfigurationPatchResourceK8sIoV1beta1({
  /// Opaque provides driver-specific configuration parameters.
  final pulumi.Input<OpaqueDeviceConfigurationPatchResourceK8sIoV1beta1?>?
  opaque,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'opaque':
          ?pulumi.Input.mapOptionalInputValue<
            OpaqueDeviceConfigurationPatchResourceK8sIoV1beta1,
            Map<String, dynamic>
          >(opaque, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      opaque: pulumi.decodeOptionalObjectInput(
        map['opaque'],
        OpaqueDeviceConfigurationPatchResourceK8sIoV1beta1.fromMap,
      ),
    );
  }
}
