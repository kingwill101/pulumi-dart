// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_rule_group_rule_action_challenge_custom_request_handling.dart';

class const GetManagedRuleGroupRuleActionChallenge({
  /// Custom handling for the counted request. See `customRequestHandling` Block for details.
  required final pulumi.Input<
    List<GetManagedRuleGroupRuleActionChallengeCustomRequestHandling>
  >
  customRequestHandlings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customRequestHandlings':
          pulumi.Input.mapInputValue<
            List<GetManagedRuleGroupRuleActionChallengeCustomRequestHandling>,
            List<Map<String, dynamic>>
          >(
            customRequestHandlings,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedRuleGroupRuleActionChallengeCustomRequestHandling,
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
          GetManagedRuleGroupRuleActionChallengeCustomRequestHandling.fromMap,
        ),
      ),
    );
  }
}
