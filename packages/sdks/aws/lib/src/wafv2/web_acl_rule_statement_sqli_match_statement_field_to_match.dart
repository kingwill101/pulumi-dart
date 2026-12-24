// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_sqli_match_statement_field_to_match_body.dart';
import 'web_acl_rule_statement_sqli_match_statement_field_to_match_cookies.dart';
import 'web_acl_rule_statement_sqli_match_statement_field_to_match_header.dart';
import 'web_acl_rule_statement_sqli_match_statement_field_to_match_header_order.dart';
import 'web_acl_rule_statement_sqli_match_statement_field_to_match_ja3_fingerprint.dart';
import 'web_acl_rule_statement_sqli_match_statement_field_to_match_ja4_fingerprint.dart';
import 'web_acl_rule_statement_sqli_match_statement_field_to_match_json_body.dart';
import 'web_acl_rule_statement_sqli_match_statement_field_to_match_single_header.dart';
import 'web_acl_rule_statement_sqli_match_statement_field_to_match_single_query_argument.dart';
import 'web_acl_rule_statement_sqli_match_statement_field_to_match_uri_fragment.dart';

class const WebAclRuleStatementSqliMatchStatementFieldToMatch({
  /// Inspect all query arguments.
  final pulumi.Input<Map<String, dynamic>?>? allQueryArguments,

  /// Inspect the request body as plain text. See Body below.
  final pulumi.Input<WebAclRuleStatementSqliMatchStatementFieldToMatchBody?>?
  body,

  /// Inspect the request cookies. See Cookies below.
  final pulumi.Input<WebAclRuleStatementSqliMatchStatementFieldToMatchCookies?>?
  cookies,

  /// Inspect a string containing the list of the request's header names, ordered as they appear in the web request. See Header Order below.
  final pulumi.Input<
    List<WebAclRuleStatementSqliMatchStatementFieldToMatchHeaderOrder>?
  >?
  headerOrders,

  /// Inspect the request headers. See Headers below.
  final pulumi.Input<
    List<WebAclRuleStatementSqliMatchStatementFieldToMatchHeader>?
  >?
  headers,

  /// Match against the request's JA3 fingerprint (CloudFront and ALB only). See JA3 Fingerprint below.
  final pulumi.Input<
    WebAclRuleStatementSqliMatchStatementFieldToMatchJa3Fingerprint?
  >?
  ja3Fingerprint,

  /// Match against the request's JA4 fingerprint (CloudFront and ALB only). See JA4 Fingerprint below.
  final pulumi.Input<
    WebAclRuleStatementSqliMatchStatementFieldToMatchJa4Fingerprint?
  >?
  ja4Fingerprint,

  /// Inspect the request body as JSON. See JSON Body below.
  final pulumi.Input<
    WebAclRuleStatementSqliMatchStatementFieldToMatchJsonBody?
  >?
  jsonBody,

  /// Inspect the HTTP method.
  final pulumi.Input<Map<String, dynamic>?>? method,

  /// Inspect the query string.
  final pulumi.Input<Map<String, dynamic>?>? queryString,

  /// Inspect a single header. See Single Header below.
  final pulumi.Input<
    WebAclRuleStatementSqliMatchStatementFieldToMatchSingleHeader?
  >?
  singleHeader,

  /// Inspect a single query argument. See Single Query Argument below.
  final pulumi.Input<
    WebAclRuleStatementSqliMatchStatementFieldToMatchSingleQueryArgument?
  >?
  singleQueryArgument,

  /// Inspect fragments of the request URI. See URI Fragment below.
  final pulumi.Input<
    WebAclRuleStatementSqliMatchStatementFieldToMatchUriFragment?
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
            WebAclRuleStatementSqliMatchStatementFieldToMatchBody,
            Map<String, dynamic>
          >(body, (value) => value.toMap()),
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSqliMatchStatementFieldToMatchCookies,
            Map<String, dynamic>
          >(cookies, (value) => value.toMap()),
      'headerOrders':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclRuleStatementSqliMatchStatementFieldToMatchHeaderOrder>,
            List<Map<String, dynamic>>
          >(
            headerOrders,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementSqliMatchStatementFieldToMatchHeaderOrder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebAclRuleStatementSqliMatchStatementFieldToMatchHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclRuleStatementSqliMatchStatementFieldToMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ja3Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSqliMatchStatementFieldToMatchJa3Fingerprint,
            Map<String, dynamic>
          >(ja3Fingerprint, (value) => value.toMap()),
      'ja4Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSqliMatchStatementFieldToMatchJa4Fingerprint,
            Map<String, dynamic>
          >(ja4Fingerprint, (value) => value.toMap()),
      'jsonBody':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSqliMatchStatementFieldToMatchJsonBody,
            Map<String, dynamic>
          >(jsonBody, (value) => value.toMap()),
      'method': ?method,
      'queryString': ?queryString,
      'singleHeader':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSqliMatchStatementFieldToMatchSingleHeader,
            Map<String, dynamic>
          >(singleHeader, (value) => value.toMap()),
      'singleQueryArgument':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSqliMatchStatementFieldToMatchSingleQueryArgument,
            Map<String, dynamic>
          >(singleQueryArgument, (value) => value.toMap()),
      'uriFragment':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSqliMatchStatementFieldToMatchUriFragment,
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
        WebAclRuleStatementSqliMatchStatementFieldToMatchBody.fromMap,
      ),
      cookies: pulumi.decodeOptionalObjectInput(
        map['cookies'],
        WebAclRuleStatementSqliMatchStatementFieldToMatchCookies.fromMap,
      ),
      headerOrders: pulumi.decodeOptionalInput(
        map['headerOrders'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementSqliMatchStatementFieldToMatchHeaderOrder.fromMap,
        ),
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclRuleStatementSqliMatchStatementFieldToMatchHeader.fromMap,
        ),
      ),
      ja3Fingerprint: pulumi.decodeOptionalObjectInput(
        map['ja3Fingerprint'],
        WebAclRuleStatementSqliMatchStatementFieldToMatchJa3Fingerprint.fromMap,
      ),
      ja4Fingerprint: pulumi.decodeOptionalObjectInput(
        map['ja4Fingerprint'],
        WebAclRuleStatementSqliMatchStatementFieldToMatchJa4Fingerprint.fromMap,
      ),
      jsonBody: pulumi.decodeOptionalObjectInput(
        map['jsonBody'],
        WebAclRuleStatementSqliMatchStatementFieldToMatchJsonBody.fromMap,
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
        WebAclRuleStatementSqliMatchStatementFieldToMatchSingleHeader.fromMap,
      ),
      singleQueryArgument: pulumi.decodeOptionalObjectInput(
        map['singleQueryArgument'],
        WebAclRuleStatementSqliMatchStatementFieldToMatchSingleQueryArgument
            .fromMap,
      ),
      uriFragment: pulumi.decodeOptionalObjectInput(
        map['uriFragment'],
        WebAclRuleStatementSqliMatchStatementFieldToMatchUriFragment.fromMap,
      ),
      uriPath: pulumi.decodeOptionalInput(
        map['uriPath'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
