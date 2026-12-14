// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'sql_injection_match_set_sql_injection_match_tuple.dart';

/// Input properties used for looking up and filtering SqlInjectionMatchSet resources.
class SqlInjectionMatchSetState {
  /// ARN of the SQL injection match set.
  final pulumi.Input<String?>? arn;
  /// Name or description of the SQL Injection Match Set.
  final pulumi.Input<String?>? name;
  /// Parts of web requests for AWS WAF to inspect for malicious SQL code and, if AWS WAF inspects a header, the name of the header. See `sqlInjectionMatchTuples` Block below for details.
  final pulumi.Input<List<SqlInjectionMatchSetSqlInjectionMatchTuple>?>? sqlInjectionMatchTuples;

  /// Creates a new [SqlInjectionMatchSetState].
  /// [arn] ARN of the SQL injection match set.
  /// [name] Name or description of the SQL Injection Match Set.
  /// [sqlInjectionMatchTuples] Parts of web requests for AWS WAF to inspect for malicious SQL code and, if AWS WAF inspects a header, the name of the header. See `sqlInjectionMatchTuples` Block below for details.
  const SqlInjectionMatchSetState({
    this.arn,
    this.name,
    this.sqlInjectionMatchTuples,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'sqlInjectionMatchTuples': ?pulumi.Input.mapOptionalInputValue<List<SqlInjectionMatchSetSqlInjectionMatchTuple>, List<Map<String, dynamic>>>(sqlInjectionMatchTuples, (value) => pulumi.Input.encodeList<SqlInjectionMatchSetSqlInjectionMatchTuple, Map<String, dynamic>>(value, (value) => value.toMap())),
    };
  }

  factory SqlInjectionMatchSetState.fromMap(Map<String, dynamic> map) {
    return SqlInjectionMatchSetState(
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      sqlInjectionMatchTuples: (() { final guardedValue = map['sqlInjectionMatchTuples']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<SqlInjectionMatchSetSqlInjectionMatchTuple>(guardedValue, (value) => SqlInjectionMatchSetSqlInjectionMatchTuple.fromMap((value as Map).cast<String, dynamic>()))); })(),
    );
  }
}
