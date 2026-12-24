// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group.dart';
import 'tag.dart';

/// Definition of awsNetworkFirewallRuleGroup
class const AwsNetworkFirewallRuleGroupProperties({
  /// Property capacity
  final pulumi.Input<int?>? capacity,

  /// Property description
  final pulumi.Input<String?>? description,

  /// Property ruleGroup
  final pulumi.Input<RuleGroup?>? ruleGroup,

  /// A resource ARN.
  final pulumi.Input<String?>? ruleGroupArn,

  /// Property ruleGroupId
  final pulumi.Input<String?>? ruleGroupId,

  /// Property ruleGroupName
  final pulumi.Input<String?>? ruleGroupName,

  /// Property tags
  final pulumi.Input<List<Tag>?>? tags,

  /// Property type
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'description': ?description,
      'ruleGroup':
          ?pulumi.Input.mapOptionalInputValue<RuleGroup, Map<String, dynamic>>(
            ruleGroup,
            (value) => value.toMap(),
          ),
      'ruleGroupArn': ?ruleGroupArn,
      'ruleGroupId': ?ruleGroupId,
      'ruleGroupName': ?ruleGroupName,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<Tag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<Tag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ruleGroup: pulumi.decodeOptionalObjectInput(
        map['ruleGroup'],
        RuleGroup.fromMap,
      ),
      ruleGroupArn: pulumi.decodeOptionalInput(
        map['ruleGroupArn'],
        pulumi.decodeString,
      ),
      ruleGroupId: pulumi.decodeOptionalInput(
        map['ruleGroupId'],
        pulumi.decodeString,
      ),
      ruleGroupName: pulumi.decodeOptionalInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, Tag.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
