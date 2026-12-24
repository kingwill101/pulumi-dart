// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_set_rule_condition_boolean_expression.dart';
import 'rule_set_rule_condition_dmarc_expression.dart';
import 'rule_set_rule_condition_ip_expression.dart';
import 'rule_set_rule_condition_number_expression.dart';
import 'rule_set_rule_condition_string_expression.dart';
import 'rule_set_rule_condition_verdict_expression.dart';

class const RuleSetRuleCondition({
  /// Boolean expression evaluated against an email attribute or Add On result. See `booleanExpression` Block.
  final pulumi.Input<RuleSetRuleConditionBooleanExpression?>? booleanExpression,

  /// DMARC policy expression evaluated against the email's DMARC result. See `dmarcExpression` Block.
  final pulumi.Input<RuleSetRuleConditionDmarcExpression?>? dmarcExpression,

  /// IP CIDR expression evaluated against the sender IP address. See `ipExpression` Block.
  final pulumi.Input<RuleSetRuleConditionIpExpression?>? ipExpression,

  /// Numeric expression evaluated against an email attribute such as message size. See `numberExpression` Block.
  final pulumi.Input<RuleSetRuleConditionNumberExpression?>? numberExpression,

  /// String expression evaluated against an email attribute, MIME header, client certificate field, or Add On result. See `stringExpression` Block.
  final pulumi.Input<RuleSetRuleConditionStringExpression?>? stringExpression,

  /// Verdict expression evaluated against email authentication results such as SPF or DKIM. See `verdictExpression` Block.
  final pulumi.Input<RuleSetRuleConditionVerdictExpression?>? verdictExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanExpression':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionBooleanExpression,
            Map<String, dynamic>
          >(booleanExpression, (value) => value.toMap()),
      'dmarcExpression':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionDmarcExpression,
            Map<String, dynamic>
          >(dmarcExpression, (value) => value.toMap()),
      'ipExpression':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionIpExpression,
            Map<String, dynamic>
          >(ipExpression, (value) => value.toMap()),
      'numberExpression':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionNumberExpression,
            Map<String, dynamic>
          >(numberExpression, (value) => value.toMap()),
      'stringExpression':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionStringExpression,
            Map<String, dynamic>
          >(stringExpression, (value) => value.toMap()),
      'verdictExpression':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleConditionVerdictExpression,
            Map<String, dynamic>
          >(verdictExpression, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanExpression: pulumi.decodeOptionalObjectInput(
        map['booleanExpression'],
        RuleSetRuleConditionBooleanExpression.fromMap,
      ),
      dmarcExpression: pulumi.decodeOptionalObjectInput(
        map['dmarcExpression'],
        RuleSetRuleConditionDmarcExpression.fromMap,
      ),
      ipExpression: pulumi.decodeOptionalObjectInput(
        map['ipExpression'],
        RuleSetRuleConditionIpExpression.fromMap,
      ),
      numberExpression: pulumi.decodeOptionalObjectInput(
        map['numberExpression'],
        RuleSetRuleConditionNumberExpression.fromMap,
      ),
      stringExpression: pulumi.decodeOptionalObjectInput(
        map['stringExpression'],
        RuleSetRuleConditionStringExpression.fromMap,
      ),
      verdictExpression: pulumi.decodeOptionalObjectInput(
        map['verdictExpression'],
        RuleSetRuleConditionVerdictExpression.fromMap,
      ),
    );
  }
}
