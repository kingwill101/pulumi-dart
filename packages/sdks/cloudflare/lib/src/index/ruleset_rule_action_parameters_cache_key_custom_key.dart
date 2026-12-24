// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ruleset_rule_action_parameters_cache_key_custom_key_cookie.dart';
import 'ruleset_rule_action_parameters_cache_key_custom_key_header.dart';
import 'ruleset_rule_action_parameters_cache_key_custom_key_host.dart';
import 'ruleset_rule_action_parameters_cache_key_custom_key_query_string.dart';
import 'ruleset_rule_action_parameters_cache_key_custom_key_user.dart';

class const RulesetRuleActionParametersCacheKeyCustomKey({
  /// Which cookies to include in the cache key.
  final pulumi.Input<RulesetRuleActionParametersCacheKeyCustomKeyCookie?>?
  cookie,

  /// Which headers to include in the cache key.
  final pulumi.Input<RulesetRuleActionParametersCacheKeyCustomKeyHeader?>?
  header,

  /// How to use the host in the cache key.
  final pulumi.Input<RulesetRuleActionParametersCacheKeyCustomKeyHost?>? host,

  /// Which query string parameters to include in or exclude from the cache key.
  final pulumi.Input<RulesetRuleActionParametersCacheKeyCustomKeyQueryString?>?
  queryString,

  /// How to use characteristics of the request user agent in the cache key.
  final pulumi.Input<RulesetRuleActionParametersCacheKeyCustomKeyUser?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookie':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheKeyCustomKeyCookie,
            Map<String, dynamic>
          >(cookie, (value) => value.toMap()),
      'header':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheKeyCustomKeyHeader,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
      'host':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheKeyCustomKeyHost,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'queryString':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheKeyCustomKeyQueryString,
            Map<String, dynamic>
          >(queryString, (value) => value.toMap()),
      'user':
          ?pulumi.Input.mapOptionalInputValue<
            RulesetRuleActionParametersCacheKeyCustomKeyUser,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookie: pulumi.decodeOptionalObjectInput(
        map['cookie'],
        RulesetRuleActionParametersCacheKeyCustomKeyCookie.fromMap,
      ),
      header: pulumi.decodeOptionalObjectInput(
        map['header'],
        RulesetRuleActionParametersCacheKeyCustomKeyHeader.fromMap,
      ),
      host: pulumi.decodeOptionalObjectInput(
        map['host'],
        RulesetRuleActionParametersCacheKeyCustomKeyHost.fromMap,
      ),
      queryString: pulumi.decodeOptionalObjectInput(
        map['queryString'],
        RulesetRuleActionParametersCacheKeyCustomKeyQueryString.fromMap,
      ),
      user: pulumi.decodeOptionalObjectInput(
        map['user'],
        RulesetRuleActionParametersCacheKeyCustomKeyUser.fromMap,
      ),
    );
  }
}
