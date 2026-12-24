// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters_cache_key_custom_key_query_string_exclude.dart';
import 'get_ruleset_rule_action_parameters_cache_key_custom_key_query_string_include.dart';

class const GetRulesetRuleActionParametersCacheKeyCustomKeyQueryString({
  /// Which query string parameters to exclude from the cache key.
  required final pulumi.Input<
    GetRulesetRuleActionParametersCacheKeyCustomKeyQueryStringExclude
  >
  exclude,

  /// Which query string parameters to include in the cache key.
  required final pulumi.Input<
    GetRulesetRuleActionParametersCacheKeyCustomKeyQueryStringInclude
  >
  include,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclude':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheKeyCustomKeyQueryStringExclude,
            Map<String, dynamic>
          >(exclude, (value) => value.toMap()),
      'include':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheKeyCustomKeyQueryStringInclude,
            Map<String, dynamic>
          >(include, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclude: pulumi.decodeObjectInput(
        map['exclude'],
        GetRulesetRuleActionParametersCacheKeyCustomKeyQueryStringExclude
            .fromMap,
      ),
      include: pulumi.decodeObjectInput(
        map['include'],
        GetRulesetRuleActionParametersCacheKeyCustomKeyQueryStringInclude
            .fromMap,
      ),
    );
  }
}
