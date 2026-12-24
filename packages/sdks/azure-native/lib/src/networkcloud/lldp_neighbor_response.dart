// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LldpNeighborResponse({
  /// The descriptive information about the port on the connected device.
  required final pulumi.Input<String> portDescription,

  /// The system-assigned name of the port on the connected device.
  required final pulumi.Input<String> portName,

  /// The descriptive information about the connected device.
  required final pulumi.Input<String> systemDescription,

  /// The system-assigned name of the connected device.
  required final pulumi.Input<String> systemName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portDescription': portDescription,
      'portName': portName,
      'systemDescription': systemDescription,
      'systemName': systemName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portDescription: pulumi.decodeInput(
        map['portDescription'],
        pulumi.decodeString,
      ),
      portName: pulumi.decodeInput(map['portName'], pulumi.decodeString),
      systemDescription: pulumi.decodeInput(
        map['systemDescription'],
        pulumi.decodeString,
      ),
      systemName: pulumi.decodeInput(map['systemName'], pulumi.decodeString),
    );
  }
}
