// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_artifacts_config_slide_generation_options_slide_example_resource.dart';

class const AnalystAgentPersonaArtifactsConfigSlideGenerationOptionsSlideExample({
  /// Represents a resource that can be used by the Analyst Agent.
  required final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigSlideGenerationOptionsSlideExampleResource
  >
  resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          pulumi.Input.mapInputValue<
            AnalystAgentPersonaArtifactsConfigSlideGenerationOptionsSlideExampleResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeObjectInput(
        map['resource'],
        AnalystAgentPersonaArtifactsConfigSlideGenerationOptionsSlideExampleResource
            .fromMap,
      ),
    );
  }
}
