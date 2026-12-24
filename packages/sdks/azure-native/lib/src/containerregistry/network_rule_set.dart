// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iprule.dart';

/// The network rule set for a container registry.
class NetworkRuleSet {
  /// The default action of allow or deny when no other rules match.
  final pulumi.Input<dynamic> defaultAction;

  /// The IP ACL rules.
  final pulumi.Input<List<IPRule>?>? ipRules;

  /// Creates a new [NetworkRuleSet].
  /// [defaultAction] The default action of allow or deny when no other rules match.
  /// [ipRules] The IP ACL rules.
  new({pulumi.Input<dynamic>? defaultAction, this.ipRules})
    : defaultAction = defaultAction ?? pulumi.Input.fromValue('Allow');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': defaultAction,
      'ipRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) => pulumi.Input.encodeList<IPRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeInput(map['defaultAction'], (value) => value),
      ipRules: pulumi.decodeOptionalInput(
        map['ipRules'],
        (value) => pulumi.decodeObjectList(value, IPRule.fromMap),
      ),
    );
  }
}
