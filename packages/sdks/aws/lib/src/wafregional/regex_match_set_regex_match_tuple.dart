// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regex_match_set_regex_match_tuple_field_to_match.dart';

class const RegexMatchSetRegexMatchTuple({
  /// Part of a web request that you want to search, such as a specified header or a query string. See `fieldToMatch` Block below for details.
  required final pulumi.Input<RegexMatchSetRegexMatchTupleFieldToMatch>
  fieldToMatch,

  /// ID of a Regex Pattern Set.
  required final pulumi.Input<String> regexPatternSetId,

  /// Text transformations used to eliminate unusual formatting that attackers use in web requests in an effort to bypass AWS WAF. For example, `CMD_LINE`, `HTML_ENTITY_DECODE` or `NONE`. See [docs](http://docs.aws.amazon.com/waf/latest/APIReference/API_ByteMatchTuple.html#WAF-Type-ByteMatchTuple-TextTransformation) for all supported values.
  required final pulumi.Input<String> textTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch':
          pulumi.Input.mapInputValue<
            RegexMatchSetRegexMatchTupleFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'regexPatternSetId': regexPatternSetId,
      'textTransformation': textTransformation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldToMatch: pulumi.decodeObjectInput(
        map['fieldToMatch'],
        RegexMatchSetRegexMatchTupleFieldToMatch.fromMap,
      ),
      regexPatternSetId: pulumi.decodeInput(
        map['regexPatternSetId'],
        pulumi.decodeString,
      ),
      textTransformation: pulumi.decodeInput(
        map['textTransformation'],
        pulumi.decodeString,
      ),
    );
  }
}
