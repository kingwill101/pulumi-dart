// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_microvms_micro_vm_egress_policy_rule.dart';

class const GetMicrovmsMicroVmEgressPolicy({
  /// What to do with a destination no rule matches: 'deny' or 'allow'. Defaults to 'deny'.
  required final pulumi.Input<String> defaultAction,

  /// An allowed destination. Set exactly one of domain or ip.
  final pulumi.Input<List<GetMicrovmsMicroVmEgressPolicyRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': defaultAction,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetMicrovmsMicroVmEgressPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetMicrovmsMicroVmEgressPolicyRule,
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
        (value) => pulumi.decodeObjectList(
          value,
          GetMicrovmsMicroVmEgressPolicyRule.fromMap,
        ),
      ),
    );
  }
}
