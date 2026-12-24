// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesGraphicSpiceImage({
  /// Sets the compression method for graphical images transmitted over the Spice connection.
  required final pulumi.Input<String> compression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'compression': compression};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeInput(map['compression'], pulumi.decodeString),
    );
  }
}
