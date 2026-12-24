// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailActionRespondImmediatelyResponse({
  /// Whether the response is disabled. Disabled responses are not used by the
  /// agent.
  final pulumi.Input<bool?>? disabled,

  /// Text for the agent to respond with.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disabled': ?disabled, 'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
