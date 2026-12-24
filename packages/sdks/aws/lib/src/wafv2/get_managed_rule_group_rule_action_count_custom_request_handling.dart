// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_rule_group_rule_action_count_custom_request_handling_insert_header.dart';

class const GetManagedRuleGroupRuleActionCountCustomRequestHandling({
  /// Headers inserted into the request. See `insertHeader` Block for details.
  required final pulumi.Input<
    List<GetManagedRuleGroupRuleActionCountCustomRequestHandlingInsertHeader>
  >
  insertHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insertHeaders':
          pulumi.Input.mapInputValue<
            List<
              GetManagedRuleGroupRuleActionCountCustomRequestHandlingInsertHeader
            >,
            List<Map<String, dynamic>>
          >(
            insertHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionCountCustomRequestHandlingInsertHeader,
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
          GetManagedRuleGroupRuleActionCountCustomRequestHandlingInsertHeader
              .fromMap,
        ),
      ),
    );
  }
}
