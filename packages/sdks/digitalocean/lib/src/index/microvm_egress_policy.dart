// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microvm_egress_policy_rule.dart';

class const MicrovmEgressPolicy({
  /// What to do with a destination no `rule` matches: `deny` or `allow`. Defaults to `deny`.
  final pulumi.Input<String?>? defaultAction,

  /// An allowed destination. Up to 50 rules. Rules match the host only: port, path and method are not considered, and a hostname that resolves to an IP is not matched by an `ip` rule. Each rule sets exactly one of:
  final pulumi.Input<List<MicrovmEgressPolicyRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': ?defaultAction,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<MicrovmEgressPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  MicrovmEgressPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, MicrovmEgressPolicyRule.fromMap),
      ),
    );
  }
}
