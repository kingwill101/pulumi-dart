// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_response.dart';
import 'tag_response.dart';

/// Definition of awsNetworkFirewallRuleGroup
class const AwsNetworkFirewallRuleGroupPropertiesResponse({
  /// Property capacity
  final pulumi.Input<int?>? capacity,

  /// Property description
  final pulumi.Input<String?>? description,

  /// Property ruleGroup
  final pulumi.Input<RuleGroupResponse?>? ruleGroup,

  /// A resource ARN.
  final pulumi.Input<String?>? ruleGroupArn,

  /// Property ruleGroupId
  final pulumi.Input<String?>? ruleGroupId,

  /// Property ruleGroupName
  final pulumi.Input<String?>? ruleGroupName,

  /// Property tags
  final pulumi.Input<List<TagResponse>?>? tags,

  /// Property type
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'description': ?description,
      'ruleGroup':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupResponse,
            Map<String, dynamic>
          >(ruleGroup, (value) => value.toMap()),
      'ruleGroupArn': ?ruleGroupArn,
      'ruleGroupId': ?ruleGroupId,
      'ruleGroupName': ?ruleGroupName,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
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
        RuleGroupResponse.fromMap,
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
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
