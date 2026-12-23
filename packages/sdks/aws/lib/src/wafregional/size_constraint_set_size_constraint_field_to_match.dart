// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class SizeConstraintSetSizeConstraintFieldToMatch {
  /// When `type` is `HEADER`, enter the name of the header that you want to search, e.g., `User-Agent` or `Referer`. If `type` is any other value, omit this field.
  final pulumi.Input<String?>? data;
  /// Part of the web request that you want AWS WAF to search for a specified string. For example, `HEADER`, `METHOD` or `BODY`. See [docs](http://docs.aws.amazon.com/waf/latest/APIReference/API_FieldToMatch.html) for all supported values.
  final pulumi.Input<String> type;

  /// Creates a new [SizeConstraintSetSizeConstraintFieldToMatch].
  /// [data] When `type` is `HEADER`, enter the name of the header that you want to search, e.g., `User-Agent` or `Referer`. If `type` is any other value, omit this field.
  /// [type] Part of the web request that you want AWS WAF to search for a specified string. For example, `HEADER`, `METHOD` or `BODY`. See [docs](http://docs.aws.amazon.com/waf/latest/APIReference/API_FieldToMatch.html) for all supported values.
  const SizeConstraintSetSizeConstraintFieldToMatch({
    this.data,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': ?data,
      'type': type,
    };
  }

  factory SizeConstraintSetSizeConstraintFieldToMatch.fromMap(Map<String, dynamic> map) {
    return SizeConstraintSetSizeConstraintFieldToMatch(
      data: (() { final guardedValue = map['data']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}
