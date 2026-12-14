// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'sql_injection_match_set_sql_injection_match_tuple_field_to_match.dart';

class SqlInjectionMatchSetSqlInjectionMatchTuple {
  /// Where in a web request to look for snippets of malicious SQL code. See `fieldToMatch` Block below for details.
  final pulumi.Input<SqlInjectionMatchSetSqlInjectionMatchTupleFieldToMatch> fieldToMatch;
  /// Text transformations used to eliminate unusual formatting that attackers use in web requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF performs the transformation on `fieldToMatch` before inspecting a request for a match. For example, `CMD_LINE`, `HTML_ENTITY_DECODE` or `NONE`. See [docs](https://docs.aws.amazon.com/waf/latest/APIReference/API_regional_SqlInjectionMatchTuple.html#WAF-Type-regional_SqlInjectionMatchTuple-TextTransformation) for all supported values.
  final pulumi.Input<String> textTransformation;

  /// Creates a new [SqlInjectionMatchSetSqlInjectionMatchTuple].
  /// [fieldToMatch] Where in a web request to look for snippets of malicious SQL code. See `fieldToMatch` Block below for details.
  /// [textTransformation] Text transformations used to eliminate unusual formatting that attackers use in web requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF performs the transformation on `fieldToMatch` before inspecting a request for a match. For example, `CMD_LINE`, `HTML_ENTITY_DECODE` or `NONE`. See [docs](https://docs.aws.amazon.com/waf/latest/APIReference/API_regional_SqlInjectionMatchTuple.html#WAF-Type-regional_SqlInjectionMatchTuple-TextTransformation) for all supported values.
  const SqlInjectionMatchSetSqlInjectionMatchTuple({
    required this.fieldToMatch,
    required this.textTransformation,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch': pulumi.Input.mapInputValue<SqlInjectionMatchSetSqlInjectionMatchTupleFieldToMatch, Map<String, dynamic>>(fieldToMatch, (value) => value.toMap()),
      'textTransformation': textTransformation,
    };
  }

  factory SqlInjectionMatchSetSqlInjectionMatchTuple.fromMap(Map<String, dynamic> map) {
    return SqlInjectionMatchSetSqlInjectionMatchTuple(
      fieldToMatch: pulumi.Input.fromValue(SqlInjectionMatchSetSqlInjectionMatchTupleFieldToMatch.fromMap((map['fieldToMatch']! as Map).cast<String, dynamic>())),
      textTransformation: pulumi.Input.fromValue(map['textTransformation'] as String),
    );
  }
}
