// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of NetWorkRuleSet - IpRules resource.
class NWRuleSetIpRules {
  /// The IP Filter Action
  final pulumi.Input<dynamic>? action;

  /// IP Mask
  final pulumi.Input<String?>? ipMask;

  /// Creates a new [NWRuleSetIpRules].
  /// [action] The IP Filter Action
  /// [ipMask] IP Mask
  new({pulumi.Input<dynamic>? action, this.ipMask})
    : action = action ?? pulumi.Input.fromValue('Allow');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'ipMask': ?ipMask};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      ipMask: pulumi.decodeOptionalInput(map['ipMask'], pulumi.decodeString),
    );
  }
}
