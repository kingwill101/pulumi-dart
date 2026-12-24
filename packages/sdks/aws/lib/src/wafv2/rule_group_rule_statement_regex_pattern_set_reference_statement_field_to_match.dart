// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_body.dart';
import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_cookies.dart';
import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_header.dart';
import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_header_order.dart';
import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_ja3_fingerprint.dart';
import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_ja4_fingerprint.dart';
import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_json_body.dart';
import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_single_header.dart';
import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_single_query_argument.dart';
import 'rule_group_rule_statement_regex_pattern_set_reference_statement_field_to_match_uri_fragment.dart';

class const RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatch({
  /// Inspect all query arguments.
  final pulumi.Input<Map<String, dynamic>?>? allQueryArguments,

  /// Inspect the request body, which immediately follows the request headers.
  final pulumi.Input<
    RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchBody?
  >?
  body,

  /// Inspect the cookies in the web request. See Cookies below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchCookies?
  >?
  cookies,

  /// Inspect the request headers. See Header Order below for details.
  final pulumi.Input<
    List<
      RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchHeaderOrder
    >?
  >?
  headerOrders,

  /// Inspect the request headers. See Headers below for details.
  final pulumi.Input<
    List<
      RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchHeader
    >?
  >?
  headers,

  /// Inspect the JA3 fingerprint. See `ja3Fingerprint` below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchJa3Fingerprint?
  >?
  ja3Fingerprint,

  /// Inspect the JA4 fingerprint. See `ja4Fingerprint` below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchJa4Fingerprint?
  >?
  ja4Fingerprint,

  /// Inspect the request body as JSON. See JSON Body for details.
  final pulumi.Input<
    RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchJsonBody?
  >?
  jsonBody,

  /// Inspect the HTTP method. The method indicates the type of operation that the request is asking the origin to perform.
  final pulumi.Input<Map<String, dynamic>?>? method,

  /// Inspect the query string. This is the part of a URL that appears after a `?` character, if any.
  final pulumi.Input<Map<String, dynamic>?>? queryString,

  /// Inspect a single header. See Single Header below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchSingleHeader?
  >?
  singleHeader,

  /// Inspect a single query argument. See Single Query Argument below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchSingleQueryArgument?
  >?
  singleQueryArgument,

  /// Inspect the part of a URL that follows the "#" symbol, providing additional information about the resource. See URI Fragment below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchUriFragment?
  >?
  uriFragment,

  /// Inspect the request URI path. This is the part of a web request that identifies a resource, for example, `/images/daily-ad.jpg`.
  final pulumi.Input<Map<String, dynamic>?>? uriPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allQueryArguments': ?allQueryArguments,
      'body':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchBody,
            Map<String, dynamic>
          >(body, (value) => value.toMap()),
      'cookies':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchCookies,
            Map<String, dynamic>
          >(cookies, (value) => value.toMap()),
      'headerOrders':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchHeaderOrder
            >,
            List<Map<String, dynamic>>
          >(
            headerOrders,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchHeaderOrder,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchHeader
            >,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ja3Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchJa3Fingerprint,
            Map<String, dynamic>
          >(ja3Fingerprint, (value) => value.toMap()),
      'ja4Fingerprint':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchJa4Fingerprint,
            Map<String, dynamic>
          >(ja4Fingerprint, (value) => value.toMap()),
      'jsonBody':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchJsonBody,
            Map<String, dynamic>
          >(jsonBody, (value) => value.toMap()),
      'method': ?method,
      'queryString': ?queryString,
      'singleHeader':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchSingleHeader,
            Map<String, dynamic>
          >(singleHeader, (value) => value.toMap()),
      'singleQueryArgument':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchSingleQueryArgument,
            Map<String, dynamic>
          >(singleQueryArgument, (value) => value.toMap()),
      'uriFragment':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchUriFragment,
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
        RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchBody
            .fromMap,
      ),
      cookies: pulumi.decodeOptionalObjectInput(
        map['cookies'],
        RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchCookies
            .fromMap,
      ),
      headerOrders: pulumi.decodeOptionalInput(
        map['headerOrders'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchHeaderOrder
              .fromMap,
        ),
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchHeader
              .fromMap,
        ),
      ),
      ja3Fingerprint: pulumi.decodeOptionalObjectInput(
        map['ja3Fingerprint'],
        RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchJa3Fingerprint
            .fromMap,
      ),
      ja4Fingerprint: pulumi.decodeOptionalObjectInput(
        map['ja4Fingerprint'],
        RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchJa4Fingerprint
            .fromMap,
      ),
      jsonBody: pulumi.decodeOptionalObjectInput(
        map['jsonBody'],
        RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchJsonBody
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
        RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchSingleHeader
            .fromMap,
      ),
      singleQueryArgument: pulumi.decodeOptionalObjectInput(
        map['singleQueryArgument'],
        RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchSingleQueryArgument
            .fromMap,
      ),
      uriFragment: pulumi.decodeOptionalObjectInput(
        map['uriFragment'],
        RuleGroupRuleStatementRegexPatternSetReferenceStatementFieldToMatchUriFragment
            .fromMap,
      ),
      uriPath: pulumi.decodeOptionalInput(
        map['uriPath'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
