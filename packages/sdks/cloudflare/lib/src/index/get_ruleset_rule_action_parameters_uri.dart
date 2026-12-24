// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters_uri_path.dart';
import 'get_ruleset_rule_action_parameters_uri_query.dart';

class const GetRulesetRuleActionParametersUri({
  /// Whether to propagate the rewritten URI to origin.
  required final pulumi.Input<bool> origin,

  /// A URI path rewrite.
  required final pulumi.Input<GetRulesetRuleActionParametersUriPath> path,

  /// A URI query rewrite.
  required final pulumi.Input<GetRulesetRuleActionParametersUriQuery> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'origin': origin,
      'path':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersUriPath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'query':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersUriQuery,
            Map<String, dynamic>
          >(query, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      origin: pulumi.decodeInput(map['origin'], pulumi.decodeBool),
      path: pulumi.decodeObjectInput(
        map['path'],
        GetRulesetRuleActionParametersUriPath.fromMap,
      ),
      query: pulumi.decodeObjectInput(
        map['query'],
        GetRulesetRuleActionParametersUriQuery.fromMap,
      ),
    );
  }
}
