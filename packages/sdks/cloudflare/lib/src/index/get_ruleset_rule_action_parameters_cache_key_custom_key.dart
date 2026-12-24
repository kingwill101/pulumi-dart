// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ruleset_rule_action_parameters_cache_key_custom_key_cookie.dart';
import 'get_ruleset_rule_action_parameters_cache_key_custom_key_header.dart';
import 'get_ruleset_rule_action_parameters_cache_key_custom_key_host.dart';
import 'get_ruleset_rule_action_parameters_cache_key_custom_key_query_string.dart';
import 'get_ruleset_rule_action_parameters_cache_key_custom_key_user.dart';

class const GetRulesetRuleActionParametersCacheKeyCustomKey({
  /// Which cookies to include in the cache key.
  required final pulumi.Input<
    GetRulesetRuleActionParametersCacheKeyCustomKeyCookie
  >
  cookie,

  /// Which headers to include in the cache key.
  required final pulumi.Input<
    GetRulesetRuleActionParametersCacheKeyCustomKeyHeader
  >
  header,

  /// How to use the host in the cache key.
  required final pulumi.Input<
    GetRulesetRuleActionParametersCacheKeyCustomKeyHost
  >
  host,

  /// Which query string parameters to include in or exclude from the cache key.
  required final pulumi.Input<
    GetRulesetRuleActionParametersCacheKeyCustomKeyQueryString
  >
  queryString,

  /// How to use characteristics of the request user agent in the cache key.
  required final pulumi.Input<
    GetRulesetRuleActionParametersCacheKeyCustomKeyUser
  >
  user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cookie':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheKeyCustomKeyCookie,
            Map<String, dynamic>
          >(cookie, (value) => value.toMap()),
      'header':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheKeyCustomKeyHeader,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
      'host':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheKeyCustomKeyHost,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'queryString':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheKeyCustomKeyQueryString,
            Map<String, dynamic>
          >(queryString, (value) => value.toMap()),
      'user':
          pulumi.Input.mapInputValue<
            GetRulesetRuleActionParametersCacheKeyCustomKeyUser,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cookie: pulumi.decodeObjectInput(
        map['cookie'],
        GetRulesetRuleActionParametersCacheKeyCustomKeyCookie.fromMap,
      ),
      header: pulumi.decodeObjectInput(
        map['header'],
        GetRulesetRuleActionParametersCacheKeyCustomKeyHeader.fromMap,
      ),
      host: pulumi.decodeObjectInput(
        map['host'],
        GetRulesetRuleActionParametersCacheKeyCustomKeyHost.fromMap,
      ),
      queryString: pulumi.decodeObjectInput(
        map['queryString'],
        GetRulesetRuleActionParametersCacheKeyCustomKeyQueryString.fromMap,
      ),
      user: pulumi.decodeObjectInput(
        map['user'],
        GetRulesetRuleActionParametersCacheKeyCustomKeyUser.fromMap,
      ),
    );
  }
}
