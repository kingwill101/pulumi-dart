// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceMac({
  /// Specifies the specific MAC address assigned to the network interface.
  required final pulumi.Input<String> address,

  /// Determines whether to validate the MAC address format.
  final pulumi.Input<String?>? check,

  /// Configures the type of MAC address assignment (static or dynamic).
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'check': ?check,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      check: pulumi.decodeOptionalInput(map['check'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
