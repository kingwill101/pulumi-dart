// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_rate_based_statement_custom_key_cookie.dart';
import 'rule_group_rule_statement_rate_based_statement_custom_key_header.dart';
import 'rule_group_rule_statement_rate_based_statement_custom_key_ja3_fingerprint.dart';
import 'rule_group_rule_statement_rate_based_statement_custom_key_ja4_fingerprint.dart';
import 'rule_group_rule_statement_rate_based_statement_custom_key_label_namespace.dart';
import 'rule_group_rule_statement_rate_based_statement_custom_key_query_argument.dart';
import 'rule_group_rule_statement_rate_based_statement_custom_key_query_string.dart';
import 'rule_group_rule_statement_rate_based_statement_custom_key_uri_path.dart';

class const RuleGroupRuleStatementRateBasedStatementCustomKey({
  final pulumi.Input<Map<String, dynamic>?>? asn,

  /// Use the value of a cookie in the request as an aggregate key. See RateLimit `cookie` below for details.
  final pulumi.Input<RuleGroupRuleStatementRateBasedStatementCustomKeyCookie?>?
  cookie,

  /// Use the first IP address in an HTTP header as an aggregate key. See `forwardedIp` below for details.
  final pulumi.Input<Map<String, dynamic>?>? forwardedIp,

  /// Use the value of a header in the request as an aggregate key. See RateLimit `header` below for details.
  final pulumi.Input<RuleGroupRuleStatementRateBasedStatementCustomKeyHeader?>?
  header,

  /// Use the request's HTTP method as an aggregate key. See RateLimit `httpMethod` below for details.
  final pulumi.Input<Map<String, dynamic>?>? httpMethod,

  /// Use the request's originating IP address as an aggregate key. See `RateLimit ip` below for details.
  final pulumi.Input<Map<String, dynamic>?>? ip,

  /// Use the JA3 fingerprint in the request as an aggregate key. See `RateLimit ja3Fingerprint` below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementCustomKeyJa3Fingerprint?
  >?
  ja3Fingerprint,

  /// Use the JA4 fingerprint in the request as an aggregate key. See `RateLimit ja4Fingerprint` below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementCustomKeyJa4Fingerprint?
  >?
  ja4Fingerprint,

  /// Use the specified label namespace as an aggregate key. See RateLimit `labelNamespace` below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementCustomKeyLabelNamespace?
  >?
  labelNamespace,

  /// Use the specified query argument as an aggregate key. See RateLimit `queryArgument` below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementCustomKeyQueryArgument?
  >?
  queryArgument,

  /// Use the request's query string as an aggregate key. See RateLimit `queryString` below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementCustomKeyQueryString?
  >?
  queryString,

  /// Use the request's URI path as an aggregate key. See RateLimit `uriPath` below for details.
  final pulumi.Input<RuleGroupRuleStatementRateBasedStatementCustomKeyUriPath?>?
  uriPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'cookie':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementCustomKeyCookie,
            Map<String, dynamic>
          >(cookie, (value) => value.toMap()),
      'forwardedIp': ?forwardedIp,
      'header':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementCustomKeyHeader,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
      'httpMethod': ?httpMethod,
      'ip': ?ip,
      'ja3Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementCustomKeyJa3Fingerprint,
            Map<String, dynamic>
          >(ja3Fingerprint, (value) => value.toMap()),
      'ja4Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementCustomKeyJa4Fingerprint,
            Map<String, dynamic>
          >(ja4Fingerprint, (value) => value.toMap()),
      'labelNamespace':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementCustomKeyLabelNamespace,
            Map<String, dynamic>
          >(labelNamespace, (value) => value.toMap()),
      'queryArgument':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementCustomKeyQueryArgument,
            Map<String, dynamic>
          >(queryArgument, (value) => value.toMap()),
      'queryString':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementCustomKeyQueryString,
            Map<String, dynamic>
          >(queryString, (value) => value.toMap()),
      'uriPath':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementCustomKeyUriPath,
            Map<String, dynamic>
          >(uriPath, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asn: pulumi.decodeOptionalInput(
        map['asn'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      cookie: pulumi.decodeOptionalObjectInput(
        map['cookie'],
        RuleGroupRuleStatementRateBasedStatementCustomKeyCookie.fromMap,
      ),
      forwardedIp: pulumi.decodeOptionalInput(
        map['forwardedIp'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      header: pulumi.decodeOptionalObjectInput(
        map['header'],
        RuleGroupRuleStatementRateBasedStatementCustomKeyHeader.fromMap,
      ),
      httpMethod: pulumi.decodeOptionalInput(
        map['httpMethod'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      ip: pulumi.decodeOptionalInput(
        map['ip'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      ja3Fingerprint: pulumi.decodeOptionalObjectInput(
        map['ja3Fingerprint'],
        RuleGroupRuleStatementRateBasedStatementCustomKeyJa3Fingerprint.fromMap,
      ),
      ja4Fingerprint: pulumi.decodeOptionalObjectInput(
        map['ja4Fingerprint'],
        RuleGroupRuleStatementRateBasedStatementCustomKeyJa4Fingerprint.fromMap,
      ),
      labelNamespace: pulumi.decodeOptionalObjectInput(
        map['labelNamespace'],
        RuleGroupRuleStatementRateBasedStatementCustomKeyLabelNamespace.fromMap,
      ),
      queryArgument: pulumi.decodeOptionalObjectInput(
        map['queryArgument'],
        RuleGroupRuleStatementRateBasedStatementCustomKeyQueryArgument.fromMap,
      ),
      queryString: pulumi.decodeOptionalObjectInput(
        map['queryString'],
        RuleGroupRuleStatementRateBasedStatementCustomKeyQueryString.fromMap,
      ),
      uriPath: pulumi.decodeOptionalObjectInput(
        map['uriPath'],
        RuleGroupRuleStatementRateBasedStatementCustomKeyUriPath.fromMap,
      ),
    );
  }
}
