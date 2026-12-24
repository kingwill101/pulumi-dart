// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of the runbook property type.
class const ContentHashResponse({
  /// Gets or sets the content hash algorithm used to hash the content.
  required final pulumi.Input<String> algorithm,

  /// Gets or sets expected hash value of the content.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'algorithm': algorithm, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
