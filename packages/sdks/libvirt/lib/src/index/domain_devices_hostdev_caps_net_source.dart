// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesHostdevCapsNetSource({
  /// Specifies the network interface to which the host device is associated.
  required final pulumi.Input<String> interface,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'interface': interface};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
    );
  }
}
