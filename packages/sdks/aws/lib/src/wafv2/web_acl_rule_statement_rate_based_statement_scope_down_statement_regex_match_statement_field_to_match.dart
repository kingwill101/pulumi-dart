// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_body.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_cookies.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_header.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_header_order.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_ja3_fingerprint.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_ja4_fingerprint.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_json_body.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_single_header.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_single_query_argument.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement_field_to_match_uri_fragment.dart';

class const WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatch({
  /// Inspect all query arguments.
  final pulumi.Input<Map<String, dynamic>?>? allQueryArguments,

  /// Inspect the request body as plain text. See Body below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchBody?
  >?
  body,

  /// Inspect the request cookies. See Cookies below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchCookies?
  >?
  cookies,

  /// Inspect a string containing the list of the request's header names, ordered as they appear in the web request. See Header Order below.
  final pulumi.Input<
    List<
      WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchHeaderOrder
    >?
  >?
  headerOrders,

  /// Inspect the request headers. See Headers below.
  final pulumi.Input<
    List<
      WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchHeader
    >?
  >?
  headers,

  /// Match against the request's JA3 fingerprint (CloudFront and ALB only). See JA3 Fingerprint below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchJa3Fingerprint?
  >?
  ja3Fingerprint,

  /// Match against the request's JA4 fingerprint (CloudFront and ALB only). See JA4 Fingerprint below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchJa4Fingerprint?
  >?
  ja4Fingerprint,

  /// Inspect the request body as JSON. See JSON Body below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchJsonBody?
  >?
  jsonBody,

  /// Inspect the HTTP method.
  final pulumi.Input<Map<String, dynamic>?>? method,

  /// Inspect the query string.
  final pulumi.Input<Map<String, dynamic>?>? queryString,

  /// Inspect a single header. See Single Header below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchSingleHeader?
  >?
  singleHeader,

  /// Inspect a single query argument. See Single Query Argument below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchSingleQueryArgument?
  >?
  singleQueryArgument,

  /// Inspect fragments of the request URI. See URI Fragment below.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchUriFragment?
  >?
  uriFragment,

  /// Inspect the request URI path.
  final pulumi.Input<Map<String, dynamic>?>? uriPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allQueryArguments': ?allQueryArguments,
      'body':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchBody,
            Map<String, dynamic>
          >(body, (value) => value.toMap()),
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchCookies,
            Map<String, dynamic>
          >(cookies, (value) => value.toMap()),
      'headerOrders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchHeaderOrder
            >,
            List<Map<String, dynamic>>
          >(
            headerOrders,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchHeaderOrder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchHeader
            >,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ja3Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchJa3Fingerprint,
            Map<String, dynamic>
          >(ja3Fingerprint, (value) => value.toMap()),
      'ja4Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchJa4Fingerprint,
            Map<String, dynamic>
          >(ja4Fingerprint, (value) => value.toMap()),
      'jsonBody':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchJsonBody,
            Map<String, dynamic>
          >(jsonBody, (value) => value.toMap()),
      'method': ?method,
      'queryString': ?queryString,
      'singleHeader':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchSingleHeader,
            Map<String, dynamic>
          >(singleHeader, (value) => value.toMap()),
      'singleQueryArgument':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchSingleQueryArgument,
            Map<String, dynamic>
          >(singleQueryArgument, (value) => value.toMap()),
      'uriFragment':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchUriFragment,
            Map<String, dynamic>
          >(uriFragment, (value) => value.toMap()),
      'uriPath': ?uriPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allQueryArguments: pulumi.decodeOptionalInput(
        map['allQueryArguments'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      body: pulumi.decodeOptionalObjectInput(
        map['body'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchBody
            .fromMap,
      ),
      cookies: pulumi.decodeOptionalObjectInput(
        map['cookies'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchCookies
            .fromMap,
      ),
      headerOrders: pulumi.decodeOptionalInput(
        map['headerOrders'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchHeaderOrder
              .fromMap,
        ),
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchHeader
              .fromMap,
        ),
      ),
      ja3Fingerprint: pulumi.decodeOptionalObjectInput(
        map['ja3Fingerprint'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchJa3Fingerprint
            .fromMap,
      ),
      ja4Fingerprint: pulumi.decodeOptionalObjectInput(
        map['ja4Fingerprint'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchJa4Fingerprint
            .fromMap,
      ),
      jsonBody: pulumi.decodeOptionalObjectInput(
        map['jsonBody'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchJsonBody
            .fromMap,
      ),
      method: pulumi.decodeOptionalInput(
        map['method'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      queryString: pulumi.decodeOptionalInput(
        map['queryString'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      singleHeader: pulumi.decodeOptionalObjectInput(
        map['singleHeader'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchSingleHeader
            .fromMap,
      ),
      singleQueryArgument: pulumi.decodeOptionalObjectInput(
        map['singleQueryArgument'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchSingleQueryArgument
            .fromMap,
      ),
      uriFragment: pulumi.decodeOptionalObjectInput(
        map['uriFragment'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatementFieldToMatchUriFragment
            .fromMap,
      ),
      uriPath: pulumi.decodeOptionalInput(
        map['uriPath'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
