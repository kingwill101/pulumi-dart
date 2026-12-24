// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generator_summarization_context_few_shot_example_output_summary_suggestion_summary_section.dart';

class const GeneratorSummarizationContextFewShotExampleOutputSummarySuggestion({
  /// Required. All the parts of generated summary.
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      GeneratorSummarizationContextFewShotExampleOutputSummarySuggestionSummarySection
    >
  >
  summarySections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'summarySections':
          pulumi.Input.mapInputValue<
            List<
              GeneratorSummarizationContextFewShotExampleOutputSummarySuggestionSummarySection
            >,
            List<Map<String, dynamic>>
          >(
            summarySections,
            (value) =>
                pulumi.Input.encodeList<
                  GeneratorSummarizationContextFewShotExampleOutputSummarySuggestionSummarySection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      summarySections: pulumi.decodeInput(
        map['summarySections'],
        (value) => pulumi.decodeObjectList(
          value,
          GeneratorSummarizationContextFewShotExampleOutputSummarySuggestionSummarySection
              .fromMap,
        ),
      ),
    );
  }
}
