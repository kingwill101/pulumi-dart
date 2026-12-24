// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SqlInjectionMatchSetSqlInjectionMatchTupleFieldToMatch({
  /// When `type` is `HEADER`, enter the name of the header that you want to search, e.g., `User-Agent` or `Referer`. If `type` is any other value, omit this field.
  final pulumi.Input<String?>? data,

  /// Part of the web request that you want AWS WAF to search for a specified string. For example, `HEADER`, `METHOD` or `BODY`. See [docs](https://docs.aws.amazon.com/waf/latest/APIReference/API_regional_FieldToMatch.html) for all supported values.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': ?data, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
