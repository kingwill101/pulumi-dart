// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_space_policies.dart';

/// Agent Space specific properties
class const AgentSpaceProperties({
  /// Description of the Agent Space
  final pulumi.Input<String?>? description,

  /// Maximum number of agents allowed in the Agent Space
  final pulumi.Input<int?>? maxAgentCount,

  /// Policy configurations for the Agent Space
  final pulumi.Input<AgentSpacePolicies?>? policies,

  /// Universal unique ID (UUID) of the Service Tree associated with this Agent Space
  final pulumi.Input<String?>? serviceTreeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'maxAgentCount': ?maxAgentCount,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            AgentSpacePolicies,
            Map<String, dynamic>
          >(policies, (value) => value.toMap()),
      'serviceTreeId': ?serviceTreeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      maxAgentCount: pulumi.decodeOptionalInput(
        map['maxAgentCount'],
        pulumi.decodeInt,
      ),
      policies: pulumi.decodeOptionalObjectInput(
        map['policies'],
        AgentSpacePolicies.fromMap,
      ),
      serviceTreeId: pulumi.decodeOptionalInput(
        map['serviceTreeId'],
        pulumi.decodeString,
      ),
    );
  }
}
