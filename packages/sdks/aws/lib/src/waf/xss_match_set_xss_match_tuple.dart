// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'xss_match_set_xss_match_tuple_field_to_match.dart';

class XssMatchSetXssMatchTuple {
  /// Where in a web request to look for cross-site scripting attacks. See `fieldToMatch` Block below for details.
  final pulumi.Input<XssMatchSetXssMatchTupleFieldToMatch> fieldToMatch;
  /// Text transformations used to eliminate unusual formatting that attackers use in web requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF performs the transformation on `fieldToMatch` before inspecting a request for a match. e.g., `CMD_LINE`, `HTML_ENTITY_DECODE` or `NONE`. See [docs](http://docs.aws.amazon.com/waf/latest/APIReference/API_XssMatchTuple.html#WAF-Type-XssMatchTuple-TextTransformation) for all supported values.
  final pulumi.Input<String> textTransformation;

  /// Creates a new [XssMatchSetXssMatchTuple].
  /// [fieldToMatch] Where in a web request to look for cross-site scripting attacks. See `fieldToMatch` Block below for details.
  /// [textTransformation] Text transformations used to eliminate unusual formatting that attackers use in web requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF performs the transformation on `fieldToMatch` before inspecting a request for a match. e.g., `CMD_LINE`, `HTML_ENTITY_DECODE` or `NONE`. See [docs](http://docs.aws.amazon.com/waf/latest/APIReference/API_XssMatchTuple.html#WAF-Type-XssMatchTuple-TextTransformation) for all supported values.
  const XssMatchSetXssMatchTuple({
    required this.fieldToMatch,
    required this.textTransformation,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldToMatch': pulumi.Input.mapInputValue<XssMatchSetXssMatchTupleFieldToMatch, Map<String, dynamic>>(fieldToMatch, (value) => value.toMap()),
      'textTransformation': textTransformation,
    };
  }

  factory XssMatchSetXssMatchTuple.fromMap(Map<String, dynamic> map) {
    return XssMatchSetXssMatchTuple(
      fieldToMatch: pulumi.Input.fromValue(XssMatchSetXssMatchTupleFieldToMatch.fromMap((map['fieldToMatch']! as Map).cast<String, dynamic>())),
      textTransformation: pulumi.Input.fromValue(map['textTransformation'] as String),
    );
  }
}
