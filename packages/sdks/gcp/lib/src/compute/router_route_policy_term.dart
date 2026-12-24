// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'router_route_policy_term_action.dart';
import 'router_route_policy_term_match.dart';

class const RouterRoutePolicyTerm({
  /// 'CEL expressions to evaluate to modify a route when this term matches.'\
  /// Structure is documented below.
  final pulumi.Input<List<RouterRoutePolicyTermAction>?>? actions,

  /// CEL expression evaluated against a route to determine if this term applies (see Policy Language).
  /// Structure is documented below.
  required final pulumi.Input<RouterRoutePolicyTermMatch> match,

  /// The evaluation priority for this term, which must be between 0 (inclusive) and 2147483648 (exclusive), and unique within the list.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouterRoutePolicyTermAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  RouterRoutePolicyTermAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'match':
          pulumi.Input.mapInputValue<
            RouterRoutePolicyTermMatch,
            Map<String, dynamic>
          >(match, (value) => value.toMap()),
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, RouterRoutePolicyTermAction.fromMap),
      ),
      match: pulumi.decodeObjectInput(
        map['match'],
        RouterRoutePolicyTermMatch.fromMap,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
