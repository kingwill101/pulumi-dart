// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountNetworkProfileNodeManagementAccessIpRule({
  /// Specifies the action of the ip rule. The only possible value is `Allow`. Defaults to `Allow`.
  final pulumi.Input<String?>? action,

  /// The CIDR block from which requests will match the rule.
  required final pulumi.Input<String> ipRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'ipRange': ipRange};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
    );
  }
}
