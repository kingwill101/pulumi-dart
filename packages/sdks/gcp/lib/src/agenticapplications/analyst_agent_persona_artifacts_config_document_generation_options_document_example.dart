// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_artifacts_config_document_generation_options_document_example_resource.dart';

class const AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExample({
  /// Represents a resource that can be used by the Analyst Agent.
  required final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExampleResource
  >
  resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          pulumi.Input.mapInputValue<
            AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExampleResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeObjectInput(
        map['resource'],
        AnalystAgentPersonaArtifactsConfigDocumentGenerationOptionsDocumentExampleResource
            .fromMap,
      ),
    );
  }
}
