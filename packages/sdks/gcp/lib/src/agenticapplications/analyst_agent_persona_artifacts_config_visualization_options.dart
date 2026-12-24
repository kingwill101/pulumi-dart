// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_artifacts_config_visualization_options_visualization_example.dart';

class const AnalystAgentPersonaArtifactsConfigVisualizationOptions({
  /// Examples for visualizations.
  final pulumi.Input<
    List<
      AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExample
    >?
  >?
  visualizationExamples,

  /// Mode for generating visualizations.
  /// Possible values:
  /// VISUALIZATION_MODE_EXPLICIT_ONLY
  /// VISUALIZATION_MODE_WHEN_NECESSARY
  /// VISUALIZATION_MODE_WHEN_HELPFUL
  /// VISUALIZATION_MODE_ALWAYS
  final pulumi.Input<String?>? visualizationMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'visualizationExamples':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExample
            >,
            List<Map<String, dynamic>>
          >(
            visualizationExamples,
            (value) =>
                pulumi.Input.encodeList<
                  AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExample,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'visualizationMode': ?visualizationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      visualizationExamples: pulumi.decodeOptionalInput(
        map['visualizationExamples'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExample
              .fromMap,
        ),
      ),
      visualizationMode: pulumi.decodeOptionalInput(
        map['visualizationMode'],
        pulumi.decodeString,
      ),
    );
  }
}
