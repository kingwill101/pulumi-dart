// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_injection_match_set_sql_injection_match_tuple.dart';

/// Input properties used for looking up and filtering SqlInjectionMatchSet resources.
class const SqlInjectionMatchSetState({
  /// ARN of the SQL injection match set.
  final pulumi.Input<String?>? arn,

  /// Name or description of the SQL Injection Match Set.
  final pulumi.Input<String?>? name,

  /// Parts of web requests for AWS WAF to inspect for malicious SQL code and, if AWS WAF inspects a header, the name of the header. See `sqlInjectionMatchTuples` Block below for details.
  final pulumi.Input<List<SqlInjectionMatchSetSqlInjectionMatchTuple>?>?
  sqlInjectionMatchTuples,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'sqlInjectionMatchTuples':
          ?pulumi.Input.mapOptionalInputValue<
            List<SqlInjectionMatchSetSqlInjectionMatchTuple>,
            List<Map<String, dynamic>>
          >(
            sqlInjectionMatchTuples,
            (value) =>
                pulumi.Input.encodeList<
                  SqlInjectionMatchSetSqlInjectionMatchTuple,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sqlInjectionMatchTuples: pulumi.decodeOptionalInput(
        map['sqlInjectionMatchTuples'],
        (value) => pulumi.decodeObjectList(
          value,
          SqlInjectionMatchSetSqlInjectionMatchTuple.fromMap,
        ),
      ),
    );
  }
}
