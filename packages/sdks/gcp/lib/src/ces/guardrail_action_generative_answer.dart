// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuardrailActionGenerativeAnswer({
  /// The prompt to use for the generative answer.
  required final pulumi.Input<String> prompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prompt': prompt};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(prompt: pulumi.decodeInput(map['prompt'], pulumi.decodeString));
  }
}
