// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'http_route_rule_action.dart';
import 'http_route_rule_match.dart';

class const HttpRouteRule({
  /// The detailed rule defining how to route matched traffic.
  /// Structure is documented below.
  final pulumi.Input<HttpRouteRuleAction?>? action,

  /// A list of matches define conditions used for matching the rule against incoming HTTP requests. Each match is independent, i.e. this rule will be matched if ANY one of the matches is satisfied.
  /// If no matches field is specified, this rule will unconditionally match traffic.
  /// If a default rule is desired to be configured, add a rule with no matches specified to the end of the rules list.
  /// Structure is documented below.
  final pulumi.Input<List<HttpRouteRuleMatch>?>? matches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            HttpRouteRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'matches':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteRuleMatch>,
            List<Map<String, dynamic>>
          >(
            matches,
            (value) =>
                pulumi.Input.encodeList<
                  HttpRouteRuleMatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        HttpRouteRuleAction.fromMap,
      ),
      matches: pulumi.decodeOptionalInput(
        map['matches'],
        (value) => pulumi.decodeObjectList(value, HttpRouteRuleMatch.fromMap),
      ),
    );
  }
}
