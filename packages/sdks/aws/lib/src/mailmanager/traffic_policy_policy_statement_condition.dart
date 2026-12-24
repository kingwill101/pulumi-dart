// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'traffic_policy_policy_statement_condition_boolean_expression.dart';
import 'traffic_policy_policy_statement_condition_ip_expression.dart';
import 'traffic_policy_policy_statement_condition_ipv6_expression.dart';
import 'traffic_policy_policy_statement_condition_string_expression.dart';
import 'traffic_policy_policy_statement_condition_tls_expression.dart';

class const TrafficPolicyPolicyStatementCondition({
  /// Boolean comparison. See `booleanExpression` Block below.
  final pulumi.Input<TrafficPolicyPolicyStatementConditionBooleanExpression?>?
  booleanExpression,

  /// IPv4 address comparison. See `ipExpression` Block below.
  final pulumi.Input<TrafficPolicyPolicyStatementConditionIpExpression?>?
  ipExpression,

  /// IPv6 address comparison. See `ipv6Expression` Block below.
  final pulumi.Input<TrafficPolicyPolicyStatementConditionIpv6Expression?>?
  ipv6Expression,

  /// String comparison. See `stringExpression` Block below.
  final pulumi.Input<TrafficPolicyPolicyStatementConditionStringExpression?>?
  stringExpression,

  /// TLS policy comparison. See `tlsExpression` Block below.
  final pulumi.Input<TrafficPolicyPolicyStatementConditionTlsExpression?>?
  tlsExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanExpression':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionBooleanExpression,
            Map<String, dynamic>
          >(booleanExpression, (value) => value.toMap()),
      'ipExpression':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionIpExpression,
            Map<String, dynamic>
          >(ipExpression, (value) => value.toMap()),
      'ipv6Expression':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionIpv6Expression,
            Map<String, dynamic>
          >(ipv6Expression, (value) => value.toMap()),
      'stringExpression':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionStringExpression,
            Map<String, dynamic>
          >(stringExpression, (value) => value.toMap()),
      'tlsExpression':
          ?pulumi.Input.mapOptionalInputValue<
            TrafficPolicyPolicyStatementConditionTlsExpression,
            Map<String, dynamic>
          >(tlsExpression, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanExpression: pulumi.decodeOptionalObjectInput(
        map['booleanExpression'],
        TrafficPolicyPolicyStatementConditionBooleanExpression.fromMap,
      ),
      ipExpression: pulumi.decodeOptionalObjectInput(
        map['ipExpression'],
        TrafficPolicyPolicyStatementConditionIpExpression.fromMap,
      ),
      ipv6Expression: pulumi.decodeOptionalObjectInput(
        map['ipv6Expression'],
        TrafficPolicyPolicyStatementConditionIpv6Expression.fromMap,
      ),
      stringExpression: pulumi.decodeOptionalObjectInput(
        map['stringExpression'],
        TrafficPolicyPolicyStatementConditionStringExpression.fromMap,
      ),
      tlsExpression: pulumi.decodeOptionalObjectInput(
        map['tlsExpression'],
        TrafficPolicyPolicyStatementConditionTlsExpression.fromMap,
      ),
    );
  }
}
