// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceMtu({
  /// Sets the specific MTU size for network communication.
  required final pulumi.Input<double> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(size: pulumi.decodeInput(map['size'], pulumi.decodeNumber));
  }
}
