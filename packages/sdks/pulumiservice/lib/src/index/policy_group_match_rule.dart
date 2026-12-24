// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_group_tag_condition.dart';

class const PolicyGroupMatchRule({
  /// Tag conditions that must all hold for the rule to match. At least one is required.
  required final pulumi.Input<List<PolicyGroupTagCondition>> conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<PolicyGroupTagCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyGroupTagCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyGroupTagCondition.fromMap),
      ),
    );
  }
}
