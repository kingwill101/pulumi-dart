// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_policy_definition_cedar.dart';

class const AgentcorePolicyDefinition({
  /// Inline Cedar policy. See `cedar` Block for details.
  required final pulumi.Input<AgentcorePolicyDefinitionCedar> cedar,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cedar':
          pulumi.Input.mapInputValue<
            AgentcorePolicyDefinitionCedar,
            Map<String, dynamic>
          >(cedar, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cedar: pulumi.decodeObjectInput(
        map['cedar'],
        AgentcorePolicyDefinitionCedar.fromMap,
      ),
    );
  }
}
