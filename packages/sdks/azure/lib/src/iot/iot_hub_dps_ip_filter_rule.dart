// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IotHubDpsIpFilterRule({
  /// The desired action for requests captured by this rule. Possible values are `Accept`, `Reject`
  required final pulumi.Input<String> action,

  /// The IP address range in CIDR notation for the rule.
  required final pulumi.Input<String> ipMask,

  /// The name of the filter.
  required final pulumi.Input<String> name,

  /// Target for requests captured by this rule. Possible values are `all`, `deviceApi` and `serviceApi`.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'ipMask': ipMask,
      'name': name,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      ipMask: pulumi.decodeInput(map['ipMask'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
