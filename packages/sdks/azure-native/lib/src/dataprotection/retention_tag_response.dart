// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Retention tag
class const RetentionTagResponse({
  /// Retention Tag version.
  required final pulumi.Input<String> eTag,

  /// Retention Tag version.
  required final pulumi.Input<String> id,

  /// Retention Tag Name to relate it to retention rule.
  required final pulumi.Input<String> tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eTag': eTag, 'id': id, 'tagName': tagName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeInput(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      tagName: pulumi.decodeInput(map['tagName'], pulumi.decodeString),
    );
  }
}
