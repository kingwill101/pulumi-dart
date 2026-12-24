// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesControllerUsbMaster({
  /// Sets the starting port number for the master USB controller device configuration.
  required final pulumi.Input<double> startPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'startPort': startPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startPort: pulumi.decodeInput(map['startPort'], pulumi.decodeNumber),
    );
  }
}
