// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeviceDevice({
  /// A description for the device.
  final pulumi.Input<String?>? description,

  /// The name of the device.
  required final pulumi.Input<String> deviceName,

  /// Amazon Web Services Internet of Things (IoT) object name.
  final pulumi.Input<String?>? iotThingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'deviceName': deviceName,
      'iotThingName': ?iotThingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      iotThingName: pulumi.decodeOptionalInput(
        map['iotThingName'],
        pulumi.decodeString,
      ),
    );
  }
}
