// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP filter rules for a provisioning Service.
class const IpFilterRuleResponse({
  /// The desired action for requests captured by this rule.
  required final pulumi.Input<String> action,

  /// The name of the IP filter rule.
  required final pulumi.Input<String> filterName,

  /// A string that contains the IP address range in CIDR notation for the rule.
  required final pulumi.Input<String> ipMask,

  /// Target for requests captured by this rule.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'filterName': filterName,
      'ipMask': ipMask,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      filterName: pulumi.decodeInput(map['filterName'], pulumi.decodeString),
      ipMask: pulumi.decodeInput(map['ipMask'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
