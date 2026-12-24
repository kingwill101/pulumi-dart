// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_artifact_example_resource.dart';

class const AnalystAgentPersonaArtifactExample({
  /// Represents a resource that can be used by the Analyst Agent.
  /// Structure is documented below.
  required final pulumi.Input<AnalystAgentPersonaArtifactExampleResource>
  resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resource':
          pulumi.Input.mapInputValue<
            AnalystAgentPersonaArtifactExampleResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resource: pulumi.decodeObjectInput(
        map['resource'],
        AnalystAgentPersonaArtifactExampleResource.fromMap,
      ),
    );
  }
}
