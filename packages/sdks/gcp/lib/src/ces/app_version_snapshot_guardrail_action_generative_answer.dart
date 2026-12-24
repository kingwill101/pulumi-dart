// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotGuardrailActionGenerativeAnswer({
  /// (Output)
  /// The prompt definition. If not set, default prompt will be used.
  final pulumi.Input<String?>? prompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prompt': ?prompt};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prompt: pulumi.decodeOptionalInput(map['prompt'], pulumi.decodeString),
    );
  }
}
