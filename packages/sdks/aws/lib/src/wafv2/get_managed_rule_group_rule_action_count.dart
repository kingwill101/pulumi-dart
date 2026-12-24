// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_rule_group_rule_action_count_custom_request_handling.dart';

class const GetManagedRuleGroupRuleActionCount({
  /// Custom handling for the counted request. See `customRequestHandling` Block for details.
  required final pulumi.Input<
    List<GetManagedRuleGroupRuleActionCountCustomRequestHandling>
  >
  customRequestHandlings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRequestHandlings':
          pulumi.Input.mapInputValue<
            List<GetManagedRuleGroupRuleActionCountCustomRequestHandling>,
            List<Map<String, dynamic>>
          >(
            customRequestHandlings,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionCountCustomRequestHandling,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customRequestHandlings: pulumi.decodeInput(
        map['customRequestHandlings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupRuleActionCountCustomRequestHandling.fromMap,
        ),
      ),
    );
  }
}
