// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxGenerativeSettingsLlmModelSettings({
  /// The selected LLM model.
  final pulumi.Input<String?>? model,

  /// The custom prompt to use.
  final pulumi.Input<String?>? promptText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'model': ?model, 'promptText': ?promptText};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      promptText: pulumi.decodeOptionalInput(
        map['promptText'],
        pulumi.decodeString,
      ),
    );
  }
}
