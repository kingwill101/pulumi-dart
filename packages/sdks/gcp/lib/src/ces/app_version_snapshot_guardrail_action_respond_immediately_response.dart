// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotGuardrailActionRespondImmediatelyResponse({
  /// (Output)
  /// Whether summarization is disabled.
  final pulumi.Input<bool?>? disabled,

  /// (Output)
  /// Text for the agent to respond with.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disabled': ?disabled, 'text': ?text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
