// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_match_http_match.dart';

class const ListenerRuleMatch({
  /// HTTP criteria that a rule must match. See `httpMatch` Block for details.
  required final pulumi.Input<ListenerRuleMatchHttpMatch> httpMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpMatch':
          pulumi.Input.mapInputValue<
            ListenerRuleMatchHttpMatch,
            Map<String, dynamic>
          >(httpMatch, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpMatch: pulumi.decodeObjectInput(
        map['httpMatch'],
        ListenerRuleMatchHttpMatch.fromMap,
      ),
    );
  }
}
