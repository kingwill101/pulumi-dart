// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'opaque_device_configuration_resource_k8s_io_v1alpha3.dart';

/// DeviceClassConfiguration is used in DeviceClass.
class const DeviceClassConfigurationResourceK8sIoV1alpha3({
  /// Opaque provides driver-specific configuration parameters.
  final pulumi.Input<OpaqueDeviceConfigurationResourceK8sIoV1alpha3?>? opaque,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'opaque':
          ?pulumi.Input.mapOptionalInputValue<
            OpaqueDeviceConfigurationResourceK8sIoV1alpha3,
            Map<String, dynamic>
          >(opaque, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      opaque: pulumi.decodeOptionalObjectInput(
        map['opaque'],
        OpaqueDeviceConfigurationResourceK8sIoV1alpha3.fromMap,
      ),
    );
  }
}
