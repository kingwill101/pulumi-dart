// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_action_count_custom_request_handling_insert_header.dart';

class const RuleGroupRuleActionCountCustomRequestHandling({
  /// `insertHeader` blocks used to define HTTP headers added to the request. See Custom HTTP Header below for details.
  required final pulumi.Input<
    List<RuleGroupRuleActionCountCustomRequestHandlingInsertHeader>
  >
  insertHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insertHeaders':
          pulumi.Input.mapInputValue<
            List<RuleGroupRuleActionCountCustomRequestHandlingInsertHeader>,
            List<Map<String, dynamic>>
          >(
            insertHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleActionCountCustomRequestHandlingInsertHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insertHeaders: pulumi.decodeInput(
        map['insertHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleActionCountCustomRequestHandlingInsertHeader.fromMap,
        ),
      ),
    );
  }
}
