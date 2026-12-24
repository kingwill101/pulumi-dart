// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_action_count_custom_request_handling.dart';

class const RuleGroupRuleActionCount({
  /// Custom handling for the web request. See Custom Request Handling below for details.
  final pulumi.Input<RuleGroupRuleActionCountCustomRequestHandling?>?
  customRequestHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRequestHandling':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleActionCountCustomRequestHandling,
            Map<String, dynamic>
          >(customRequestHandling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRequestHandling: pulumi.decodeOptionalObjectInput(
        map['customRequestHandling'],
        RuleGroupRuleActionCountCustomRequestHandling.fromMap,
      ),
    );
  }
}
