// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_injection_match_set_sql_injection_match_tuple.dart';

/// {@template pulumi_wafregional_sql_injection_match_set_sql_injection_match_set_args_doc}
/// The set of arguments for SqlInjectionMatchSet.
/// {@endtemplate}
/// {@macro pulumi_wafregional_sql_injection_match_set_sql_injection_match_set_args_doc}
class const SqlInjectionMatchSetArgs({
  /// Name or description of the SQL Injection Match Set.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Parts of web requests that you want AWS WAF to inspect for malicious SQL code and, if you want AWS WAF to inspect a header, the name of the header. See `sqlInjectionMatchTuple` Block below for details.
  final pulumi.Input<List<SqlInjectionMatchSetSqlInjectionMatchTuple>?>?
  sqlInjectionMatchTuples,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
