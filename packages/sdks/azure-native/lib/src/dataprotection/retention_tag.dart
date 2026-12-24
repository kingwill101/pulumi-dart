// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Retention tag
class const RetentionTag({
  /// Retention Tag Name to relate it to retention rule.
  required final pulumi.Input<String> tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tagName': tagName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tagName: pulumi.decodeInput(map['tagName'], pulumi.decodeString),
    );
  }
}
