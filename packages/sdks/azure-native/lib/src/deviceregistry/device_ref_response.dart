// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines which device and endpoint to use for this asset
class const DeviceRefResponse({
  /// Name of the device resource
  required final pulumi.Input<String> deviceName,

  /// The name of endpoint to use
  required final pulumi.Input<String> endpointName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'endpointName': endpointName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
    );
  }
}
