// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stateful_rule_group_override_response.dart';

/// Definition of StatefulRuleGroupReference
class const StatefulRuleGroupReferenceResponse({
  /// Property override
  final pulumi.Input<StatefulRuleGroupOverrideResponse?>? override,

  /// Property priority
  final pulumi.Input<int?>? priority,

  /// A resource ARN.
  final pulumi.Input<String?>? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'override':
          ?pulumi.Input.mapOptionalInputValue<
            StatefulRuleGroupOverrideResponse,
            Map<String, dynamic>
          >(override, (value) => value.toMap()),
      'priority': ?priority,
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      override: pulumi.decodeOptionalObjectInput(
        map['override'],
        StatefulRuleGroupOverrideResponse.fromMap,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
