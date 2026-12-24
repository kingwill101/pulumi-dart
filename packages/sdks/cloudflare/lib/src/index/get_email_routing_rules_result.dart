// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_routing_rules_result_action.dart';
import 'get_email_routing_rules_result_matcher.dart';

class const GetEmailRoutingRulesResult({
  /// List actions patterns.
  required final pulumi.Input<List<GetEmailRoutingRulesResultAction>> actions,

  /// Routing rule status.
  required final pulumi.Input<bool> enabled,

  /// Routing rule identifier.
  required final pulumi.Input<String> id,

  /// Matching patterns to forward to your actions. Creating or updating a rule requires exactly one matcher.
  required final pulumi.Input<List<GetEmailRoutingRulesResultMatcher>> matchers,

  /// Routing rule name.
  required final pulumi.Input<String> name,

  /// Priority of the routing rule.
  required final pulumi.Input<double> priority,

  /// Routing rule tag. (Deprecated, replaced by routing rule identifier)
  required final pulumi.Input<String> tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetEmailRoutingRulesResultAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetEmailRoutingRulesResultAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
      'id': id,
      'matchers':
          pulumi.Input.mapInputValue<
            List<GetEmailRoutingRulesResultMatcher>,
            List<Map<String, dynamic>>
          >(
            matchers,
            (value) =>
                pulumi.Input.encodeList<
                  GetEmailRoutingRulesResultMatcher,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'priority': priority,
      'tag': tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailRoutingRulesResultAction.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      matchers: pulumi.decodeInput(
        map['matchers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEmailRoutingRulesResultMatcher.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeNumber),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
    );
  }
}
