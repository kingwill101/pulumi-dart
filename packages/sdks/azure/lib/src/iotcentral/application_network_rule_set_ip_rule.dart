// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationNetworkRuleSetIpRule({
  /// The IP address range in CIDR notation for the IP Rule.
  required final pulumi.Input<String> ipMask,

  /// The name of the IP Rule
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipMask': ipMask, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipMask: pulumi.decodeInput(map['ipMask'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
