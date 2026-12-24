// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_action.dart';
import 'listener_rule_match.dart';

/// Input properties used for looking up and filtering ListenerRule resources.
class const ListenerRuleState({
  /// Action for the listener rule. See `action` Block for details.
  final pulumi.Input<ListenerRuleAction?>? action,

  /// ARN for the listener rule.
  final pulumi.Input<String?>? arn,

  /// ID or ARN of the listener.
  final pulumi.Input<String?>? listenerIdentifier,

  /// Rule match. See `match` Block for details.
  final pulumi.Input<ListenerRuleMatch?>? match,

  /// Name of the rule. Must be unique within the listener. Valid characters are a-z, 0-9, and hyphens (-). You can't use a hyphen as the first or last character, or immediately after another hyphen.
  final pulumi.Input<String?>? name,

  /// Priority assigned to the rule. Each rule for a specific listener must have a unique priority. The lower the priority number the higher the priority.
  final pulumi.Input<int?>? priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Unique identifier for the listener rule.
  final pulumi.Input<String?>? ruleId,

  /// ID or ARN of the service.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? serviceIdentifier,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'arn': ?arn,
      'listenerIdentifier': ?listenerIdentifier,
      'match':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'name': ?name,
      'priority': ?priority,
      'region': ?region,
      'ruleId': ?ruleId,
      'serviceIdentifier': ?serviceIdentifier,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        ListenerRuleAction.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      listenerIdentifier: pulumi.decodeOptionalInput(
        map['listenerIdentifier'],
        pulumi.decodeString,
      ),
      match: pulumi.decodeOptionalObjectInput(
        map['match'],
        ListenerRuleMatch.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      serviceIdentifier: pulumi.decodeOptionalInput(
        map['serviceIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
