// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiEvaluationItemEvaluationRequestPromptPromptTemplateData({
  /// The values for fields in the prompt template, as a JSON string mapping
  /// field names to Content objects.
  final pulumi.Input<String?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'values': ?values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeOptionalInput(map['values'], pulumi.decodeString),
    );
  }
}
