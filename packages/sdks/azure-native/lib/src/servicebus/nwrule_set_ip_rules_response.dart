// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of NetWorkRuleSet - IpRules resource.
class NWRuleSetIpRulesResponse {
  /// The IP Filter Action
  final pulumi.Input<String?>? action;

  /// IP Mask
  final pulumi.Input<String?>? ipMask;

  /// Creates a new [NWRuleSetIpRulesResponse].
  /// [action] The IP Filter Action
  /// [ipMask] IP Mask
  new({pulumi.Input<String?>? action, this.ipMask})
    : action = action ?? pulumi.Input.fromValue('Allow');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'ipMask': ?ipMask};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      ipMask: pulumi.decodeOptionalInput(map['ipMask'], pulumi.decodeString),
    );
  }
}
