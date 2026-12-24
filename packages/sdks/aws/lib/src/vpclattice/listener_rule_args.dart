// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_action.dart';
import 'listener_rule_match.dart';

/// {@template pulumi_vpclattice_listener_rule_listener_rule_args_doc}
/// The set of arguments for ListenerRule.
/// {@endtemplate}
/// {@macro pulumi_vpclattice_listener_rule_listener_rule_args_doc}
class const ListenerRuleArgs({
  /// Action for the listener rule. See `action` Block for details.
  required final pulumi.Input<ListenerRuleAction> action,

  /// ID or ARN of the listener.
  required final pulumi.Input<String> listenerIdentifier,

  /// Rule match. See `match` Block for details.
  required final pulumi.Input<ListenerRuleMatch> match,

  /// Name of the rule. Must be unique within the listener. Valid characters are a-z, 0-9, and hyphens (-). You can't use a hyphen as the first or last character, or immediately after another hyphen.
  final pulumi.Input<String?>? name,

  /// Priority assigned to the rule. Each rule for a specific listener must have a unique priority. The lower the priority number the higher the priority.
  required final pulumi.Input<int> priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID or ARN of the service.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> serviceIdentifier,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<ListenerRuleAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'listenerIdentifier': listenerIdentifier,
      'match':
          pulumi.Input.mapInputValue<ListenerRuleMatch, Map<String, dynamic>>(
            match,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'priority': priority,
      'region': ?region,
      'serviceIdentifier': serviceIdentifier,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        ListenerRuleAction.fromMap,
      ),
      listenerIdentifier: pulumi.decodeInput(
        map['listenerIdentifier'],
        pulumi.decodeString,
      ),
      match: pulumi.decodeObjectInput(map['match'], ListenerRuleMatch.fromMap),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceIdentifier: pulumi.decodeInput(
        map['serviceIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
