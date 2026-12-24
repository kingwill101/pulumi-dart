// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_space_compliance_status_response.dart';
import 'agent_space_policies_response.dart';

/// Agent Space specific properties
class const AgentSpacePropertiesResponse({
  /// Compliance status of the Agent Space
  required final pulumi.Input<AgentSpaceComplianceStatusResponse>
  complianceStatus,

  /// Current number of agents in the Agent Space
  required final pulumi.Input<int> currentAgentCount,

  /// Description of the Agent Space
  final pulumi.Input<String?>? description,

  /// Timestamp of the last policy propagation to agents in this Agent Space
  required final pulumi.Input<String> lastPolicyPropagation,

  /// Maximum number of agents allowed in the Agent Space
  final pulumi.Input<int?>? maxAgentCount,

  /// List of agents referencing the Agent Space
  required final pulumi.Input<List<String>> memberAgents,

  /// Policy configurations for the Agent Space
  final pulumi.Input<AgentSpacePoliciesResponse?>? policies,

  /// Provisioning state of the Agent Space
  required final pulumi.Input<String> provisioningState,

  /// Universal unique ID (UUID) of the Service Tree associated with this Agent Space
  final pulumi.Input<String?>? serviceTreeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceStatus':
          pulumi.Input.mapInputValue<
            AgentSpaceComplianceStatusResponse,
            Map<String, dynamic>
          >(complianceStatus, (value) => value.toMap()),
      'currentAgentCount': currentAgentCount,
      'description': ?description,
      'lastPolicyPropagation': lastPolicyPropagation,
      'maxAgentCount': ?maxAgentCount,
      'memberAgents': memberAgents,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            AgentSpacePoliciesResponse,
            Map<String, dynamic>
          >(policies, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'serviceTreeId': ?serviceTreeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceStatus: pulumi.decodeObjectInput(
        map['complianceStatus'],
        AgentSpaceComplianceStatusResponse.fromMap,
      ),
      currentAgentCount: pulumi.decodeInput(
        map['currentAgentCount'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastPolicyPropagation: pulumi.decodeInput(
        map['lastPolicyPropagation'],
        pulumi.decodeString,
      ),
      maxAgentCount: pulumi.decodeOptionalInput(
        map['maxAgentCount'],
        pulumi.decodeInt,
      ),
      memberAgents: pulumi.decodeInput(
        map['memberAgents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policies: pulumi.decodeOptionalObjectInput(
        map['policies'],
        AgentSpacePoliciesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceTreeId: pulumi.decodeOptionalInput(
        map['serviceTreeId'],
        pulumi.decodeString,
      ),
    );
  }
}
