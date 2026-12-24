// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IoTHubNetworkRuleSetIpRule({
  /// The desired action for requests captured by this rule. Possible values are `Allow`. Defaults to `Allow`.
  final pulumi.Input<String?>? action,

  /// The IP address range in CIDR notation for the ip rule.
  required final pulumi.Input<String> ipMask,

  /// The name of the ip rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'ipMask': ipMask, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      ipMask: pulumi.decodeInput(map['ipMask'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
