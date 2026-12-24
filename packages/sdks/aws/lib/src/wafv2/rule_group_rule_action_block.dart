// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_action_block_custom_response.dart';

class const RuleGroupRuleActionBlock({
  /// Custom response for the web request. See Custom Response below for details.
  final pulumi.Input<RuleGroupRuleActionBlockCustomResponse?>? customResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResponse':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleActionBlockCustomResponse,
            Map<String, dynamic>
          >(customResponse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResponse: pulumi.decodeOptionalObjectInput(
        map['customResponse'],
        RuleGroupRuleActionBlockCustomResponse.fromMap,
      ),
    );
  }
}
