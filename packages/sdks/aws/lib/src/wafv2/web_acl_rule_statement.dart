// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_and_statement.dart';
import 'web_acl_rule_statement_asn_match_statement.dart';
import 'web_acl_rule_statement_byte_match_statement.dart';
import 'web_acl_rule_statement_geo_match_statement.dart';
import 'web_acl_rule_statement_ip_set_reference_statement.dart';
import 'web_acl_rule_statement_label_match_statement.dart';
import 'web_acl_rule_statement_managed_rule_group_statement.dart';
import 'web_acl_rule_statement_not_statement.dart';
import 'web_acl_rule_statement_or_statement.dart';
import 'web_acl_rule_statement_rate_based_statement.dart';
import 'web_acl_rule_statement_regex_match_statement.dart';
import 'web_acl_rule_statement_regex_pattern_set_reference_statement.dart';
import 'web_acl_rule_statement_rule_group_reference_statement.dart';
import 'web_acl_rule_statement_size_constraint_statement.dart';
import 'web_acl_rule_statement_sqli_match_statement.dart';
import 'web_acl_rule_statement_xss_match_statement.dart';

class const WebAclRuleStatement({
  /// Logical AND statement that combines multiple statements. See And Statement below.
  final pulumi.Input<WebAclRuleStatementAndStatement?>? andStatement,

  /// Match requests based on Autonomous System Number (ASN). See ASN Match Statement below.
  final pulumi.Input<WebAclRuleStatementAsnMatchStatement?>? asnMatchStatement,

  /// Match requests based on byte patterns. See Byte Match Statement below.
  final pulumi.Input<WebAclRuleStatementByteMatchStatement?>?
  byteMatchStatement,

  /// Match requests by geographic location. See Geo Match Statement below.
  final pulumi.Input<WebAclRuleStatementGeoMatchStatement?>? geoMatchStatement,

  /// Reference to an IP set. See IP Set Reference Statement below.
  final pulumi.Input<WebAclRuleStatementIpSetReferenceStatement?>?
  ipSetReferenceStatement,

  /// Match requests based on labels. See Label Match Statement below.
  final pulumi.Input<WebAclRuleStatementLabelMatchStatement?>?
  labelMatchStatement,

  /// Reference to a managed rule group. See Managed Rule Group Statement below.
  final pulumi.Input<WebAclRuleStatementManagedRuleGroupStatement?>?
  managedRuleGroupStatement,

  /// Logical NOT statement that negates a single statement. See Not Statement below.
  final pulumi.Input<WebAclRuleStatementNotStatement?>? notStatement,

  /// Logical OR statement that combines multiple statements. See Or Statement below.
  final pulumi.Input<WebAclRuleStatementOrStatement?>? orStatement,

  /// Rate-based rule to track request rates. See Rate Based Statement below.
  final pulumi.Input<WebAclRuleStatementRateBasedStatement?>?
  rateBasedStatement,

  /// Match requests using regex patterns. See Regex Match Statement below.
  final pulumi.Input<WebAclRuleStatementRegexMatchStatement?>?
  regexMatchStatement,

  /// Reference to a regex pattern set. See Regex Pattern Set Reference Statement below.
  final pulumi.Input<WebAclRuleStatementRegexPatternSetReferenceStatement?>?
  regexPatternSetReferenceStatement,

  /// Reference to a rule group. See Rule Group Reference Statement below.
  final pulumi.Input<WebAclRuleStatementRuleGroupReferenceStatement?>?
  ruleGroupReferenceStatement,

  /// Match requests based on size constraints. See Size Constraint Statement below.
  final pulumi.Input<WebAclRuleStatementSizeConstraintStatement?>?
  sizeConstraintStatement,

  /// Match requests that appear to contain SQL injection attacks. See SQL Injection Match Statement below.
  final pulumi.Input<WebAclRuleStatementSqliMatchStatement?>?
  sqliMatchStatement,

  /// Match requests that appear to contain cross-site scripting attacks. See Cross-Site Scripting Match Statement below.
  ///
  /// &gt; **NOTE:** Logical statements (`andStatement`, `notStatement`, `orStatement`) can be nested up to 3 levels deep. This matches the nesting limit of the `aws.wafv2.WebAcl` resource. As in AWS WAF, `managedRuleGroupStatement`, `rateBasedStatement` and `ruleGroupReferenceStatement` can only be used at the top level of a rule's `statement`, not inside a logical statement.
  final pulumi.Input<WebAclRuleStatementXssMatchStatement?>? xssMatchStatement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'andStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementAndStatement,
            Map<String, dynamic>
          >(andStatement, (value) => value.toMap()),
      'asnMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementAsnMatchStatement,
            Map<String, dynamic>
          >(asnMatchStatement, (value) => value.toMap()),
      'byteMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementByteMatchStatement,
            Map<String, dynamic>
          >(byteMatchStatement, (value) => value.toMap()),
      'geoMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementGeoMatchStatement,
            Map<String, dynamic>
          >(geoMatchStatement, (value) => value.toMap()),
      'ipSetReferenceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementIpSetReferenceStatement,
            Map<String, dynamic>
          >(ipSetReferenceStatement, (value) => value.toMap()),
      'labelMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementLabelMatchStatement,
            Map<String, dynamic>
          >(labelMatchStatement, (value) => value.toMap()),
      'managedRuleGroupStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementManagedRuleGroupStatement,
            Map<String, dynamic>
          >(managedRuleGroupStatement, (value) => value.toMap()),
      'notStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementNotStatement,
            Map<String, dynamic>
          >(notStatement, (value) => value.toMap()),
      'orStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementOrStatement,
            Map<String, dynamic>
          >(orStatement, (value) => value.toMap()),
      'rateBasedStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRateBasedStatement,
            Map<String, dynamic>
          >(rateBasedStatement, (value) => value.toMap()),
      'regexMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRegexMatchStatement,
            Map<String, dynamic>
          >(regexMatchStatement, (value) => value.toMap()),
      'regexPatternSetReferenceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRegexPatternSetReferenceStatement,
            Map<String, dynamic>
          >(regexPatternSetReferenceStatement, (value) => value.toMap()),
      'ruleGroupReferenceStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementRuleGroupReferenceStatement,
            Map<String, dynamic>
          >(ruleGroupReferenceStatement, (value) => value.toMap()),
      'sizeConstraintStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSizeConstraintStatement,
            Map<String, dynamic>
          >(sizeConstraintStatement, (value) => value.toMap()),
      'sqliMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSqliMatchStatement,
            Map<String, dynamic>
          >(sqliMatchStatement, (value) => value.toMap()),
      'xssMatchStatement':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementXssMatchStatement,
            Map<String, dynamic>
          >(xssMatchStatement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      andStatement: pulumi.decodeOptionalObjectInput(
        map['andStatement'],
        WebAclRuleStatementAndStatement.fromMap,
      ),
      asnMatchStatement: pulumi.decodeOptionalObjectInput(
        map['asnMatchStatement'],
        WebAclRuleStatementAsnMatchStatement.fromMap,
      ),
      byteMatchStatement: pulumi.decodeOptionalObjectInput(
        map['byteMatchStatement'],
        WebAclRuleStatementByteMatchStatement.fromMap,
      ),
      geoMatchStatement: pulumi.decodeOptionalObjectInput(
        map['geoMatchStatement'],
        WebAclRuleStatementGeoMatchStatement.fromMap,
      ),
      ipSetReferenceStatement: pulumi.decodeOptionalObjectInput(
        map['ipSetReferenceStatement'],
        WebAclRuleStatementIpSetReferenceStatement.fromMap,
      ),
      labelMatchStatement: pulumi.decodeOptionalObjectInput(
        map['labelMatchStatement'],
        WebAclRuleStatementLabelMatchStatement.fromMap,
      ),
      managedRuleGroupStatement: pulumi.decodeOptionalObjectInput(
        map['managedRuleGroupStatement'],
        WebAclRuleStatementManagedRuleGroupStatement.fromMap,
      ),
      notStatement: pulumi.decodeOptionalObjectInput(
        map['notStatement'],
        WebAclRuleStatementNotStatement.fromMap,
      ),
      orStatement: pulumi.decodeOptionalObjectInput(
        map['orStatement'],
        WebAclRuleStatementOrStatement.fromMap,
      ),
      rateBasedStatement: pulumi.decodeOptionalObjectInput(
        map['rateBasedStatement'],
        WebAclRuleStatementRateBasedStatement.fromMap,
      ),
      regexMatchStatement: pulumi.decodeOptionalObjectInput(
        map['regexMatchStatement'],
        WebAclRuleStatementRegexMatchStatement.fromMap,
      ),
      regexPatternSetReferenceStatement: pulumi.decodeOptionalObjectInput(
        map['regexPatternSetReferenceStatement'],
        WebAclRuleStatementRegexPatternSetReferenceStatement.fromMap,
      ),
      ruleGroupReferenceStatement: pulumi.decodeOptionalObjectInput(
        map['ruleGroupReferenceStatement'],
        WebAclRuleStatementRuleGroupReferenceStatement.fromMap,
      ),
      sizeConstraintStatement: pulumi.decodeOptionalObjectInput(
        map['sizeConstraintStatement'],
        WebAclRuleStatementSizeConstraintStatement.fromMap,
      ),
      sqliMatchStatement: pulumi.decodeOptionalObjectInput(
        map['sqliMatchStatement'],
        WebAclRuleStatementSqliMatchStatement.fromMap,
      ),
      xssMatchStatement: pulumi.decodeOptionalObjectInput(
        map['xssMatchStatement'],
        WebAclRuleStatementXssMatchStatement.fromMap,
      ),
    );
  }
}
