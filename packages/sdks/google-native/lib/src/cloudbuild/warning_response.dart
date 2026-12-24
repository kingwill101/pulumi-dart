// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A non-fatal problem encountered during the execution of the build.
class const WarningResponse({
  /// The priority for this warning.
  required final pulumi.Input<String> priority,

  /// Explanation of the warning generated.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'priority': priority, 'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeString),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
