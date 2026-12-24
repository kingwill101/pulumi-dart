// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_and_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_asn_match_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_byte_match_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_geo_match_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_ip_set_reference_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_label_match_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_not_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_or_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_regex_pattern_set_reference_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_size_constraint_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_sqli_match_statement.dart';
import 'rule_group_rule_statement_rate_based_statement_scope_down_statement_xss_match_statement.dart';

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatement({
  /// Logical rule statement used to combine other rule statements with AND logic. See AND Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementAndStatement?
  >?
  andStatement,

  /// Rule statement that inspects web traffic based on the Autonomous System Number (ASN) associated with the request's IP address. See ASN Match Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatement?
  >?
  asnMatchStatement,

  /// Rule statement that defines a string match search for AWS WAF to apply to web requests. See Byte Match Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatement?
  >?
  byteMatchStatement,

  /// Rule statement used to identify web requests based on country of origin. See GEO Match Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatement?
  >?
  geoMatchStatement,

  /// Rule statement used to detect web requests coming from particular IP addresses or address ranges. See IP Set Reference Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatement?
  >?
  ipSetReferenceStatement,

  /// Rule statement that defines a string match search against labels that have been added to the web request by rules that have already run in the web ACL. See Label Match Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementLabelMatchStatement?
  >?
  labelMatchStatement,

  /// Logical rule statement used to negate the results of another rule statement. See NOT Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementNotStatement?
  >?
  notStatement,

  /// Logical rule statement used to combine other rule statements with OR logic. See OR Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementOrStatement?
  >?
  orStatement,

  /// Rule statement used to search web request components for a match against a single regular expression. See Regex Match Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatement?
  >?
  regexMatchStatement,

  /// Rule statement used to search web request components for matches with regular expressions. See Regex Pattern Set Reference Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatement?
  >?
  regexPatternSetReferenceStatement,

  /// Rule statement that compares a number of bytes against the size of a request component, using a comparison operator, such as greater than (&gt;) or less than (&lt;). See Size Constraint Statement below for more details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatement?
  >?
  sizeConstraintStatement,

  /// SQL injection match condition identifies the part of web requests, such as the URI or the query string, that you want AWS WAF to inspect. See SQL Injection Match Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatement?
  >?
  sqliMatchStatement,

  /// Rule statement that defines a cross-site scripting (XSS) match search for AWS WAF to apply to web requests. See XSS Match Statement below for details.
  final pulumi.Input<
    RuleGroupRuleStatementRateBasedStatementScopeDownStatementXssMatchStatement?
  >?
  xssMatchStatement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'andStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementAndStatement,
            Map<String, dynamic>
          >(andStatement, (value) => value.toMap()),
      'asnMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatement,
            Map<String, dynamic>
          >(asnMatchStatement, (value) => value.toMap()),
      'byteMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatement,
            Map<String, dynamic>
          >(byteMatchStatement, (value) => value.toMap()),
      'geoMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatement,
            Map<String, dynamic>
          >(geoMatchStatement, (value) => value.toMap()),
      'ipSetReferenceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatement,
            Map<String, dynamic>
          >(ipSetReferenceStatement, (value) => value.toMap()),
      'labelMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementLabelMatchStatement,
            Map<String, dynamic>
          >(labelMatchStatement, (value) => value.toMap()),
      'notStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementNotStatement,
            Map<String, dynamic>
          >(notStatement, (value) => value.toMap()),
      'orStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementOrStatement,
            Map<String, dynamic>
          >(orStatement, (value) => value.toMap()),
      'regexMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatement,
            Map<String, dynamic>
          >(regexMatchStatement, (value) => value.toMap()),
      'regexPatternSetReferenceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatement,
            Map<String, dynamic>
          >(regexPatternSetReferenceStatement, (value) => value.toMap()),
      'sizeConstraintStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatement,
            Map<String, dynamic>
          >(sizeConstraintStatement, (value) => value.toMap()),
      'sqliMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatement,
            Map<String, dynamic>
          >(sqliMatchStatement, (value) => value.toMap()),
      'xssMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            RuleGroupRuleStatementRateBasedStatementScopeDownStatementXssMatchStatement,
            Map<String, dynamic>
          >(xssMatchStatement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      andStatement: pulumi.decodeOptionalObjectInput(
        map['andStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementAndStatement
            .fromMap,
      ),
      asnMatchStatement: pulumi.decodeOptionalObjectInput(
        map['asnMatchStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatement
            .fromMap,
      ),
      byteMatchStatement: pulumi.decodeOptionalObjectInput(
        map['byteMatchStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementByteMatchStatement
            .fromMap,
      ),
      geoMatchStatement: pulumi.decodeOptionalObjectInput(
        map['geoMatchStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatement
            .fromMap,
      ),
      ipSetReferenceStatement: pulumi.decodeOptionalObjectInput(
        map['ipSetReferenceStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatement
            .fromMap,
      ),
      labelMatchStatement: pulumi.decodeOptionalObjectInput(
        map['labelMatchStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementLabelMatchStatement
            .fromMap,
      ),
      notStatement: pulumi.decodeOptionalObjectInput(
        map['notStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementNotStatement
            .fromMap,
      ),
      orStatement: pulumi.decodeOptionalObjectInput(
        map['orStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementOrStatement
            .fromMap,
      ),
      regexMatchStatement: pulumi.decodeOptionalObjectInput(
        map['regexMatchStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatement
            .fromMap,
      ),
      regexPatternSetReferenceStatement: pulumi.decodeOptionalObjectInput(
        map['regexPatternSetReferenceStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatement
            .fromMap,
      ),
      sizeConstraintStatement: pulumi.decodeOptionalObjectInput(
        map['sizeConstraintStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatement
            .fromMap,
      ),
      sqliMatchStatement: pulumi.decodeOptionalObjectInput(
        map['sqliMatchStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatement
            .fromMap,
      ),
      xssMatchStatement: pulumi.decodeOptionalObjectInput(
        map['xssMatchStatement'],
        RuleGroupRuleStatementRateBasedStatementScopeDownStatementXssMatchStatement
            .fromMap,
      ),
    );
  }
}
