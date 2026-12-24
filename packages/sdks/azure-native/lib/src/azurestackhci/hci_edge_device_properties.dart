// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_configuration.dart';

/// properties for Arc-enabled edge device with HCI OS.
class const HciEdgeDeviceProperties({
  /// Device Configuration
  final pulumi.Input<DeviceConfiguration?>? deviceConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceConfiguration,
            Map<String, dynamic>
          >(deviceConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceConfiguration: pulumi.decodeOptionalObjectInput(
        map['deviceConfiguration'],
        DeviceConfiguration.fromMap,
      ),
    );
  }
}
