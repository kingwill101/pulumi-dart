// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppCustomRule({
  /// Condition for a URL rewrite or redirect rule, such as a country code.
  final pulumi.Input<String?>? condition,

  /// Source pattern for a URL rewrite or redirect rule.
  required final pulumi.Input<String> source,

  /// Status code for a URL rewrite or redirect rule. Valid values: `200`, `301`, `302`, `404`, `404-200`.
  final pulumi.Input<String?>? status,

  /// Target pattern for a URL rewrite or redirect rule.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'source': source,
      'status': ?status,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
