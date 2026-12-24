// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The device state, as reported by the device.
class const DeviceStateResponse({
  /// The device state data.
  required final pulumi.Input<String> binaryData,

  /// [Output only] The time at which this state version was updated in Cloud IoT Core.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binaryData': binaryData,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binaryData: pulumi.decodeInput(map['binaryData'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
