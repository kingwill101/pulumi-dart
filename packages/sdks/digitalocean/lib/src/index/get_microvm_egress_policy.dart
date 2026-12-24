// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_microvm_egress_policy_rule.dart';

class const GetMicrovmEgressPolicy({
  /// What happens to a destination no rule matches: `deny` or `allow`.
  required final pulumi.Input<String> defaultAction,

  /// The allowed destinations. Each has a `domain` or an `ip`.
  final pulumi.Input<List<GetMicrovmEgressPolicyRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': defaultAction,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetMicrovmEgressPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetMicrovmEgressPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetMicrovmEgressPolicyRule.fromMap),
      ),
    );
  }
}
