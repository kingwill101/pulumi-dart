// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_artifacts_config_visualization_options_visualization_example_resource.dart';

class const AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExample({
  /// Represents a resource that can be used by the Analyst Agent.
  required final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResource
  >
  resource,

  /// The type of the visualization (e.g. "Bar Chart", "Line Chart").
  required final pulumi.Input<String> visualizationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          pulumi.Input.mapInputValue<
            AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
      'visualizationType': visualizationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeObjectInput(
        map['resource'],
        AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResource
            .fromMap,
      ),
      visualizationType: pulumi.decodeInput(
        map['visualizationType'],
        pulumi.decodeString,
      ),
    );
  }
}
