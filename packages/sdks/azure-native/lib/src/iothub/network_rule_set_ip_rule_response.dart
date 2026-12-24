// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Rule to be applied as part of Network Rule Set
class NetworkRuleSetIpRuleResponse {
  /// IP Filter Action
  final pulumi.Input<String?>? action;

  /// Name of the IP filter rule.
  final pulumi.Input<String> filterName;

  /// A string that contains the IP address range in CIDR notation for the rule.
  final pulumi.Input<String> ipMask;

  /// Creates a new [NetworkRuleSetIpRuleResponse].
  /// [action] IP Filter Action
  /// [filterName] Name of the IP filter rule.
  /// [ipMask] A string that contains the IP address range in CIDR notation for the rule.
  new({
    pulumi.Input<String?>? action,
    required this.filterName,
    required this.ipMask,
  }) : action = action ?? pulumi.Input.fromValue('Allow');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'filterName': filterName,
      'ipMask': ipMask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      filterName: pulumi.decodeInput(map['filterName'], pulumi.decodeString),
      ipMask: pulumi.decodeInput(map['ipMask'], pulumi.decodeString),
    );
  }
}
