// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'size_constraint_set_size_constraint_field_to_match.dart';

class const SizeConstraintSetSizeConstraint({
  /// Type of comparison you want to perform. For example, `EQ`, `NE`, `LT`, `GT`. See [docs](https://docs.aws.amazon.com/waf/latest/APIReference/API_wafRegional_SizeConstraint.html) for all supported values.
  required final pulumi.Input<String> comparisonOperator,

  /// Where in a web request to look for the size constraint. See `fieldToMatch` Block below for details.
  required final pulumi.Input<SizeConstraintSetSizeConstraintFieldToMatch>
  fieldToMatch,

  /// Size in bytes that you want to compare against the size of the specified `fieldToMatch`. Valid values are between 0 - 21474836480 bytes (0 - 20 GB).
  required final pulumi.Input<int> size,

  /// Text transformations used to eliminate unusual formatting that attackers use in web requests in an effort to bypass AWS WAF. If you specify a transformation, AWS WAF performs the transformation on `fieldToMatch` before inspecting a request for a match. For example, `CMD_LINE`, `HTML_ENTITY_DECODE` or `NONE`. See [docs](http://docs.aws.amazon.com/waf/latest/APIReference/API_SizeConstraint.html#WAF-Type-SizeConstraint-TextTransformation) for all supported values. **Note:** if you choose `BODY` as `type`, you must choose `NONE` because CloudFront forwards only the first 8192 bytes for inspection.
  required final pulumi.Input<String> textTransformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comparisonOperator': comparisonOperator,
      'fieldToMatch':
          pulumi.Input.mapInputValue<
            SizeConstraintSetSizeConstraintFieldToMatch,
            Map<String, dynamic>
          >(fieldToMatch, (value) => value.toMap()),
      'size': size,
      'textTransformation': textTransformation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparisonOperator: pulumi.decodeInput(
        map['comparisonOperator'],
        pulumi.decodeString,
      ),
      fieldToMatch: pulumi.decodeObjectInput(
        map['fieldToMatch'],
        SizeConstraintSetSizeConstraintFieldToMatch.fromMap,
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      textTransformation: pulumi.decodeInput(
        map['textTransformation'],
        pulumi.decodeString,
      ),
    );
  }
}
