// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecStaticSiteCorsAllowOrigins({
  /// Exact string match.
  final pulumi.Input<String?>? exact,

  /// Prefix-based match.
  final pulumi.Input<String?>? prefix,

  /// RE2 style regex-based match.
  final pulumi.Input<String?>? regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exact': ?exact,
      'prefix': ?prefix,
      'regex': ?regex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exact: pulumi.decodeOptionalInput(map['exact'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
    );
  }
}
