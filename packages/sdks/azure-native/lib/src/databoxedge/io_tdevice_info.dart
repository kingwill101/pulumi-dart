// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authentication.dart';

/// Metadata of IoT device/IoT Edge device to be configured.
class const IoTDeviceInfo({
  /// Encrypted IoT device/IoT edge device connection string.
  final pulumi.Input<Authentication?>? authentication,

  /// ID of the IoT device/edge device.
  required final pulumi.Input<String> deviceId,

  /// Host name for the IoT hub associated to the device.
  required final pulumi.Input<String> ioTHostHub,

  /// Id for the IoT hub associated to the device.
  final pulumi.Input<String?>? ioTHostHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            Authentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'deviceId': deviceId,
      'ioTHostHub': ioTHostHub,
      'ioTHostHubId': ?ioTHostHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        Authentication.fromMap,
      ),
      deviceId: pulumi.decodeInput(map['deviceId'], pulumi.decodeString),
      ioTHostHub: pulumi.decodeInput(map['ioTHostHub'], pulumi.decodeString),
      ioTHostHubId: pulumi.decodeOptionalInput(
        map['ioTHostHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
