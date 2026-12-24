// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_artifacts_config_slide_generation_options_slide_example.dart';

class const AnalystAgentPersonaArtifactsConfigSlideGenerationOptions({
  /// Format for slide export.
  /// Possible values:
  /// PDF
  /// PNG
  /// PPTX
  /// GOOGLE_SLIDES
  final pulumi.Input<String?>? exportFormat,

  /// Examples for slide generation.
  final pulumi.Input<
    List<AnalystAgentPersonaArtifactsConfigSlideGenerationOptionsSlideExample>?
  >?
  slideExamples,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportFormat': ?exportFormat,
      'slideExamples':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AnalystAgentPersonaArtifactsConfigSlideGenerationOptionsSlideExample
            >,
            List<Map<String, dynamic>>
          >(
            slideExamples,
            (value) =>
                pulumi.Input.encodeList<
                  AnalystAgentPersonaArtifactsConfigSlideGenerationOptionsSlideExample,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportFormat: pulumi.decodeOptionalInput(
        map['exportFormat'],
        pulumi.decodeString,
      ),
      slideExamples: pulumi.decodeOptionalInput(
        map['slideExamples'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalystAgentPersonaArtifactsConfigSlideGenerationOptionsSlideExample
              .fromMap,
        ),
      ),
    );
  }
}
