// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerDeviceRequest({
  /// List of device capabilities. Only used with `nvidia` driver (e.g., `gpu`, `compute`, `utility`).
  final pulumi.Input<List<String>?>? capabilities,

  /// Number of devices to request. Use -1 for all devices. Only used with `nvidia` driver.
  final pulumi.Input<int?>? count,

  /// List of device IDs or CDI device identifiers (e.g., `nvidia.com/gpu=all`).
  final pulumi.Input<List<String>?>? deviceIds,

  /// The device driver to use. Common values: `cdi` for CDI devices, `nvidia` for NVIDIA GPU requests.
  final pulumi.Input<String?>? driver,

  /// Driver-specific options.
  final pulumi.Input<Map<String, String>?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities': ?capabilities,
      'count': ?count,
      'deviceIds': ?deviceIds,
      'driver': ?driver,
      'options': ?options,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      deviceIds: pulumi.decodeOptionalInput(
        map['deviceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
