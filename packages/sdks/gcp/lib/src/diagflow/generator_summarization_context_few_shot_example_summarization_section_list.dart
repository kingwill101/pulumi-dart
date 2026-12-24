// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generator_summarization_context_few_shot_example_summarization_section_list_summarization_section.dart';

class const GeneratorSummarizationContextFewShotExampleSummarizationSectionList({
  /// Optional. Summarization sections.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      GeneratorSummarizationContextFewShotExampleSummarizationSectionListSummarizationSection
    >?
  >?
  summarizationSections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'summarizationSections':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GeneratorSummarizationContextFewShotExampleSummarizationSectionListSummarizationSection
            >,
            List<Map<String, dynamic>>
          >(
            summarizationSections,
            (value) =>
                pulumi.Input.encodeList<
                  GeneratorSummarizationContextFewShotExampleSummarizationSectionListSummarizationSection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      summarizationSections: pulumi.decodeOptionalInput(
        map['summarizationSections'],
        (value) => pulumi.decodeObjectList(
          value,
          GeneratorSummarizationContextFewShotExampleSummarizationSectionListSummarizationSection
              .fromMap,
        ),
      ),
    );
  }
}
