// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_and_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_asn_match_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_byte_match_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_geo_match_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_ip_set_reference_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_label_match_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_not_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_or_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_match_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_regex_pattern_set_reference_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_size_constraint_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_sqli_match_statement.dart';
import 'web_acl_rule_statement_rate_based_statement_scope_down_statement_xss_match_statement.dart';

class const WebAclRuleStatementRateBasedStatementScopeDownStatement({
  /// Logical AND statement that combines multiple statements. See And Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementAndStatement?
  >?
  andStatement,

  /// Match requests based on Autonomous System Number (ASN). See ASN Match Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatement?
  >?
  asnMatchStatement,

  /// Match requests based on byte patterns. See Byte Match Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatement?
  >?
  byteMatchStatement,

  /// Match requests by geographic location. See Geo Match Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatement?
  >?
  geoMatchStatement,

  /// Reference to an IP set. See IP Set Reference Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatement?
  >?
  ipSetReferenceStatement,

  /// Match requests based on labels. See Label Match Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementLabelMatchStatement?
  >?
  labelMatchStatement,

  /// Logical NOT statement that negates a single statement. See Not Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementNotStatement?
  >?
  notStatement,

  /// Logical OR statement that combines multiple statements. See Or Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementOrStatement?
  >?
  orStatement,

  /// Match requests using regex patterns. See Regex Match Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatement?
  >?
  regexMatchStatement,

  /// Rule statement used to search web request components for matches with regular expressions from a RegexPatternSet.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatement?
  >?
  regexPatternSetReferenceStatement,

  /// Match requests based on size constraints. See Size Constraint Statement above.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatement?
  >?
  sizeConstraintStatement,

  /// Match requests that appear to contain SQL injection attacks.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatement?
  >?
  sqliMatchStatement,

  /// Match requests that appear to contain cross-site scripting attacks.
  ///
  /// &gt; **NOTE:** Logical statements (`andStatement`, `notStatement`, `orStatement`) can be nested up to 2 levels deep. This matches the nesting limit of the `aws.wafv2.WebAcl` resource.
  final pulumi.Input<
    WebAclRuleStatementRateBasedStatementScopeDownStatementXssMatchStatement?
  >?
  xssMatchStatement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'andStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementAndStatement,
            Map<String, dynamic>
          >(andStatement, (value) => value.toMap()),
      'asnMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatement,
            Map<String, dynamic>
          >(asnMatchStatement, (value) => value.toMap()),
      'byteMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatement,
            Map<String, dynamic>
          >(byteMatchStatement, (value) => value.toMap()),
      'geoMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatement,
            Map<String, dynamic>
          >(geoMatchStatement, (value) => value.toMap()),
      'ipSetReferenceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatement,
            Map<String, dynamic>
          >(ipSetReferenceStatement, (value) => value.toMap()),
      'labelMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementLabelMatchStatement,
            Map<String, dynamic>
          >(labelMatchStatement, (value) => value.toMap()),
      'notStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementNotStatement,
            Map<String, dynamic>
          >(notStatement, (value) => value.toMap()),
      'orStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementOrStatement,
            Map<String, dynamic>
          >(orStatement, (value) => value.toMap()),
      'regexMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatement,
            Map<String, dynamic>
          >(regexMatchStatement, (value) => value.toMap()),
      'regexPatternSetReferenceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatement,
            Map<String, dynamic>
          >(regexPatternSetReferenceStatement, (value) => value.toMap()),
      'sizeConstraintStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatement,
            Map<String, dynamic>
          >(sizeConstraintStatement, (value) => value.toMap()),
      'sqliMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatement,
            Map<String, dynamic>
          >(sqliMatchStatement, (value) => value.toMap()),
      'xssMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatementScopeDownStatementXssMatchStatement,
            Map<String, dynamic>
          >(xssMatchStatement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      andStatement: pulumi.decodeOptionalObjectInput(
        map['andStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementAndStatement
            .fromMap,
      ),
      asnMatchStatement: pulumi.decodeOptionalObjectInput(
        map['asnMatchStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementAsnMatchStatement
            .fromMap,
      ),
      byteMatchStatement: pulumi.decodeOptionalObjectInput(
        map['byteMatchStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementByteMatchStatement
            .fromMap,
      ),
      geoMatchStatement: pulumi.decodeOptionalObjectInput(
        map['geoMatchStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementGeoMatchStatement
            .fromMap,
      ),
      ipSetReferenceStatement: pulumi.decodeOptionalObjectInput(
        map['ipSetReferenceStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementIpSetReferenceStatement
            .fromMap,
      ),
      labelMatchStatement: pulumi.decodeOptionalObjectInput(
        map['labelMatchStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementLabelMatchStatement
            .fromMap,
      ),
      notStatement: pulumi.decodeOptionalObjectInput(
        map['notStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementNotStatement
            .fromMap,
      ),
      orStatement: pulumi.decodeOptionalObjectInput(
        map['orStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementOrStatement
            .fromMap,
      ),
      regexMatchStatement: pulumi.decodeOptionalObjectInput(
        map['regexMatchStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexMatchStatement
            .fromMap,
      ),
      regexPatternSetReferenceStatement: pulumi.decodeOptionalObjectInput(
        map['regexPatternSetReferenceStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatement
            .fromMap,
      ),
      sizeConstraintStatement: pulumi.decodeOptionalObjectInput(
        map['sizeConstraintStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementSizeConstraintStatement
            .fromMap,
      ),
      sqliMatchStatement: pulumi.decodeOptionalObjectInput(
        map['sqliMatchStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementSqliMatchStatement
            .fromMap,
      ),
      xssMatchStatement: pulumi.decodeOptionalObjectInput(
        map['xssMatchStatement'],
        WebAclRuleStatementRateBasedStatementScopeDownStatementXssMatchStatement
            .fromMap,
      ),
    );
  }
}
