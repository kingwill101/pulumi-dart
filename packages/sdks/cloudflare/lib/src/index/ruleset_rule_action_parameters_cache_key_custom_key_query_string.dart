// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_cache_key_custom_key_query_string_exclude.dart';
import 'ruleset_rule_action_parameters_cache_key_custom_key_query_string_include.dart';

class const RulesetRuleActionParametersCacheKeyCustomKeyQueryString({
  /// Which query string parameters to exclude from the cache key.
  final pulumi.Input<
    RulesetRuleActionParametersCacheKeyCustomKeyQueryStringExclude?
  >?
  exclude,

  /// Which query string parameters to include in the cache key.
  final pulumi.Input<
    RulesetRuleActionParametersCacheKeyCustomKeyQueryStringInclude?
  >?
  include,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclude':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheKeyCustomKeyQueryStringExclude,
            Map<String, dynamic>
          >(exclude, (value) => value.toMap()),
      'include':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheKeyCustomKeyQueryStringInclude,
            Map<String, dynamic>
          >(include, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclude: pulumi.decodeOptionalObjectInput(
        map['exclude'],
        RulesetRuleActionParametersCacheKeyCustomKeyQueryStringExclude.fromMap,
      ),
      include: pulumi.decodeOptionalObjectInput(
        map['include'],
        RulesetRuleActionParametersCacheKeyCustomKeyQueryStringInclude.fromMap,
      ),
    );
  }
}
