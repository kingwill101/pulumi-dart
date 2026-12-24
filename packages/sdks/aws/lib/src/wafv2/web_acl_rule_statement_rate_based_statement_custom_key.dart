// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_custom_key_cookie.dart';
import 'web_acl_rule_statement_rate_based_statement_custom_key_header.dart';
import 'web_acl_rule_statement_rate_based_statement_custom_key_ja3_fingerprint.dart';
import 'web_acl_rule_statement_rate_based_statement_custom_key_ja4_fingerprint.dart';
import 'web_acl_rule_statement_rate_based_statement_custom_key_label_namespace.dart';
import 'web_acl_rule_statement_rate_based_statement_custom_key_query_argument.dart';
import 'web_acl_rule_statement_rate_based_statement_custom_key_query_string.dart';
import 'web_acl_rule_statement_rate_based_statement_custom_key_uri_path.dart';

class const WebAclRuleStatementRateBasedStatementCustomKey({
  final pulumi.Input<Map<String, dynamic>?>? asn,

  /// Use a cookie as an aggregate key. See Custom Key Cookie below.
  final pulumi.Input<WebAclRuleStatementRateBasedStatementCustomKeyCookie?>?
  cookie,

  /// Use the forwarded IP address as an aggregate key.
  final pulumi.Input<Map<String, dynamic>?>? forwardedIp,

  /// Use a header as an aggregate key. See Custom Key Header below.
  final pulumi.Input<WebAclRuleStatementRateBasedStatementCustomKeyHeader?>?
  header,

  /// Use the HTTP method as an aggregate key.
  final pulumi.Input<Map<String, dynamic>?>? httpMethod,

  /// Use the IP address as an aggregate key.
  final pulumi.Input<Map<String, dynamic>?>? ip,

  /// Match against the request's JA3 fingerprint (CloudFront and ALB only). See JA3 Fingerprint below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementCustomKeyJa3Fingerprint?
  >?
  ja3Fingerprint,

  /// Match against the request's JA4 fingerprint (CloudFront and ALB only). See JA4 Fingerprint below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementCustomKeyJa4Fingerprint?
  >?
  ja4Fingerprint,

  /// Use a label namespace as an aggregate key. See Custom Key Label Namespace below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementCustomKeyLabelNamespace?
  >?
  labelNamespace,

  /// Use a query argument as an aggregate key. See Custom Key Query Argument below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementCustomKeyQueryArgument?
  >?
  queryArgument,

  /// Use the query string as an aggregate key.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementCustomKeyQueryString?
  >?
  queryString,

  /// Use the URI path as an aggregate key.
  final pulumi.Input<WebAclRuleStatementRateBasedStatementCustomKeyUriPath?>?
  uriPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asn': ?asn,
      'cookie':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementCustomKeyCookie,
            Map<String, dynamic>
          >(cookie, (value) => value.toMap()),
      'forwardedIp': ?forwardedIp,
      'header':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementCustomKeyHeader,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
      'httpMethod': ?httpMethod,
      'ip': ?ip,
      'ja3Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementCustomKeyJa3Fingerprint,
            Map<String, dynamic>
          >(ja3Fingerprint, (value) => value.toMap()),
      'ja4Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementCustomKeyJa4Fingerprint,
            Map<String, dynamic>
          >(ja4Fingerprint, (value) => value.toMap()),
      'labelNamespace':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementCustomKeyLabelNamespace,
            Map<String, dynamic>
          >(labelNamespace, (value) => value.toMap()),
      'queryArgument':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementCustomKeyQueryArgument,
            Map<String, dynamic>
          >(queryArgument, (value) => value.toMap()),
      'queryString':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementCustomKeyQueryString,
            Map<String, dynamic>
          >(queryString, (value) => value.toMap()),
      'uriPath':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementCustomKeyUriPath,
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
        WebAclRuleStatementRateBasedStatementCustomKeyCookie.fromMap,
      ),
      forwardedIp: pulumi.decodeOptionalInput(
        map['forwardedIp'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      header: pulumi.decodeOptionalObjectInput(
        map['header'],
        WebAclRuleStatementRateBasedStatementCustomKeyHeader.fromMap,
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
        WebAclRuleStatementRateBasedStatementCustomKeyJa3Fingerprint.fromMap,
      ),
      ja4Fingerprint: pulumi.decodeOptionalObjectInput(
        map['ja4Fingerprint'],
        WebAclRuleStatementRateBasedStatementCustomKeyJa4Fingerprint.fromMap,
      ),
      labelNamespace: pulumi.decodeOptionalObjectInput(
        map['labelNamespace'],
        WebAclRuleStatementRateBasedStatementCustomKeyLabelNamespace.fromMap,
      ),
      queryArgument: pulumi.decodeOptionalObjectInput(
        map['queryArgument'],
        WebAclRuleStatementRateBasedStatementCustomKeyQueryArgument.fromMap,
      ),
      queryString: pulumi.decodeOptionalObjectInput(
        map['queryString'],
        WebAclRuleStatementRateBasedStatementCustomKeyQueryString.fromMap,
      ),
      uriPath: pulumi.decodeOptionalObjectInput(
        map['uriPath'],
        WebAclRuleStatementRateBasedStatementCustomKeyUriPath.fromMap,
      ),
    );
  }
}
