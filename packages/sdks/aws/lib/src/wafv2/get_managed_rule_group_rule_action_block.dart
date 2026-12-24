// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_rule_group_rule_action_block_custom_response.dart';

class const GetManagedRuleGroupRuleActionBlock({
  /// Custom response for the blocked request. See `customResponse` Block for details.
  required final pulumi.Input<
    List<GetManagedRuleGroupRuleActionBlockCustomResponse>
  >
  customResponses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customResponses':
          pulumi.Input.mapInputValue<
            List<GetManagedRuleGroupRuleActionBlockCustomResponse>,
            List<Map<String, dynamic>>
          >(
            customResponses,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionBlockCustomResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customResponses: pulumi.decodeInput(
        map['customResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedRuleGroupRuleActionBlockCustomResponse.fromMap,
        ),
      ),
    );
  }
}
