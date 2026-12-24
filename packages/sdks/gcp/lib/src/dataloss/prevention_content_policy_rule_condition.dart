// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_rule_condition_info_type_condition.dart';

class const PreventionContentPolicyRuleCondition({
  /// A condition based on info types.
  /// Structure is documented below.
  final pulumi.Input<PreventionContentPolicyRuleConditionInfoTypeCondition?>?
  infoTypeCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infoTypeCondition':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyRuleConditionInfoTypeCondition,
            Map<String, dynamic>
          >(infoTypeCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infoTypeCondition: pulumi.decodeOptionalObjectInput(
        map['infoTypeCondition'],
        PreventionContentPolicyRuleConditionInfoTypeCondition.fromMap,
      ),
    );
  }
}
