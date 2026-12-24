// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Path to match for routing.
class const HttpRouteMatchPathResponse({
  /// replacement string for matched part of the Uri.
  final pulumi.Input<String?>? rewrite,

  /// how to match value in the Uri
  required final pulumi.Input<String> type,

  /// Uri path to match for request.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rewrite': ?rewrite, 'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rewrite: pulumi.decodeOptionalInput(map['rewrite'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
