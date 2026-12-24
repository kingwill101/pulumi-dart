// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GeneratorSummarizationContextFewShotExampleOutputSummarySuggestionSummarySection({
  /// Required. Name of the section.
  required final pulumi.Input<String> section,

  /// Required. Summary text for the section.
  required final pulumi.Input<String> summary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'section': section, 'summary': summary};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      section: pulumi.decodeInput(map['section'], pulumi.decodeString),
      summary: pulumi.decodeInput(map['summary'], pulumi.decodeString),
    );
  }
}
