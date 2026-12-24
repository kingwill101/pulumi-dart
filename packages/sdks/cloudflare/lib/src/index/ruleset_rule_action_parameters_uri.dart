// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_uri_path.dart';
import 'ruleset_rule_action_parameters_uri_query.dart';

class const RulesetRuleActionParametersUri({
  /// A URI path rewrite.
  final pulumi.Input<RulesetRuleActionParametersUriPath?>? path,

  /// A URI query rewrite.
  final pulumi.Input<RulesetRuleActionParametersUriQuery?>? query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersUriPath,
            Map<String, dynamic>
          >(path, (value) => value.toMap()),
      'query':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersUriQuery,
            Map<String, dynamic>
          >(query, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalObjectInput(
        map['path'],
        RulesetRuleActionParametersUriPath.fromMap,
      ),
      query: pulumi.decodeOptionalObjectInput(
        map['query'],
        RulesetRuleActionParametersUriQuery.fromMap,
      ),
    );
  }
}
