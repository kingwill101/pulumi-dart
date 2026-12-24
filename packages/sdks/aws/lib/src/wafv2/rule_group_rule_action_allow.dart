// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_action_allow_custom_request_handling.dart';

class const RuleGroupRuleActionAllow({
  /// Custom handling for the web request. See Custom Request Handling below for details.
  final pulumi.Input<RuleGroupRuleActionAllowCustomRequestHandling?>?
  customRequestHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRequestHandling':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleActionAllowCustomRequestHandling,
            Map<String, dynamic>
          >(customRequestHandling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRequestHandling: pulumi.decodeOptionalObjectInput(
        map['customRequestHandling'],
        RuleGroupRuleActionAllowCustomRequestHandling.fromMap,
      ),
    );
  }
}
