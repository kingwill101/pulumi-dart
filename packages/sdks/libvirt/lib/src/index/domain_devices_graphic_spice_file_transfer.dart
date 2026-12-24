// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicSpiceFileTransfer({
  /// Enables or disables file transfer functionality for the Spice connection.
  required final pulumi.Input<String> enable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enable': enable};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enable: pulumi.decodeInput(map['enable'], pulumi.decodeString));
  }
}
