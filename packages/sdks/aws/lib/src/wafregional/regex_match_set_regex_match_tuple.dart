// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'regex_match_set_regex_match_tuple_field_to_match.dart';

class RegexMatchSetRegexMatchTuple {
  /// Part of a web request that you want to search, such as a specified header or a query string. See `fieldToMatch` Block below for details.
  final pulumi.Input<RegexMatchSetRegexMatchTupleFieldToMatch> fieldToMatch;
  /// ID of a Regex Pattern Set.
  final pulumi.Input<String> regexPatternSetId;
  /// Text transformations used to eliminate unusual formatting that attackers use in web requests in an effort to bypass AWS WAF. For example, `CMD_LINE`, `HTML_ENTITY_DECODE` or `NONE`. See [docs](http://docs.aws.amazon.com/waf/latest/APIReference/API_ByteMatchTuple.html#WAF-Type-ByteMatchTuple-TextTransformation) for all supported values.
  final pulumi.Input<String> textTransformation;

  /// Creates a new [RegexMatchSetRegexMatchTuple].
  /// [fieldToMatch] Part of a web request that you want to search, such as a specified header or a query string. See `fieldToMatch` Block below for details.
  /// [regexPatternSetId] ID of a Regex Pattern Set.
  /// [textTransformation] Text transformations used to eliminate unusual formatting that attackers use in web requests in an effort to bypass AWS WAF. For example, `CMD_LINE`, `HTML_ENTITY_DECODE` or `NONE`. See [docs](http://docs.aws.amazon.com/waf/latest/APIReference/API_ByteMatchTuple.html#WAF-Type-ByteMatchTuple-TextTransformation) for all supported values.
  const RegexMatchSetRegexMatchTuple({
    required this.fieldToMatch,
    required this.regexPatternSetId,
    required this.textTransformation,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch': pulumi.Input.mapInputValue<RegexMatchSetRegexMatchTupleFieldToMatch, Map<String, dynamic>>(fieldToMatch, (value) => value.toMap()),
      'regexPatternSetId': regexPatternSetId,
      'textTransformation': textTransformation,
    };
  }

  factory RegexMatchSetRegexMatchTuple.fromMap(Map<String, dynamic> map) {
    return RegexMatchSetRegexMatchTuple(
      fieldToMatch: pulumi.Input.fromValue(RegexMatchSetRegexMatchTupleFieldToMatch.fromMap((map['fieldToMatch']! as Map).cast<String, dynamic>())),
      regexPatternSetId: pulumi.Input.fromValue(map['regexPatternSetId'] as String),
      textTransformation: pulumi.Input.fromValue(map['textTransformation'] as String),
    );
  }
}
