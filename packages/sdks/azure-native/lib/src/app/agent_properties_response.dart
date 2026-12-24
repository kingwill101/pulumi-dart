// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_configuration_response.dart';
import 'agent_identity_response.dart';
import 'default_model_response.dart';
import 'incident_management_configuration_response.dart';
import 'knowledge_graph_configuration_response.dart';
import 'log_configuration_response.dart';

/// Properties of the Agent
class const AgentPropertiesResponse({
  /// Configuration for action
  final pulumi.Input<ActionConfigurationResponse?>? actionConfiguration,

  /// The endpoint of the Agent
  required final pulumi.Input<String> agentEndpoint,

  /// Agent identity configuration for accessing resources
  final pulumi.Input<AgentIdentityResponse?>? agentIdentity,

  /// The agent space ID referenced by the agent
  final pulumi.Input<String?>? agentSpaceId,

  /// Default AI model configuration for the agent
  final pulumi.Input<DefaultModelResponse?>? defaultModel,

  /// Incident management configurations
  final pulumi.Input<IncidentManagementConfigurationResponse?>?
  incidentManagementConfiguration,

  /// Knowledge graph configuration for agent
  final pulumi.Input<KnowledgeGraphConfigurationResponse?>?
  knowledgeGraphConfiguration,

  /// Log configurations
  final pulumi.Input<LogConfigurationResponse?>? logConfiguration,

  /// The power state of the Agent
  required final pulumi.Input<String> powerState,

  /// Provisioning state of the Agent
  required final pulumi.Input<String> provisioningState,

  /// The running state of the Agent
  required final pulumi.Input<String> runningState,

  /// The upgrade channel of the agent
  final pulumi.Input<String?>? upgradeChannel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ActionConfigurationResponse,
            Map<String, dynamic>
          >(actionConfiguration, (value) => value.toMap()),
      'agentEndpoint': agentEndpoint,
      'agentIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            AgentIdentityResponse,
            Map<String, dynamic>
          >(agentIdentity, (value) => value.toMap()),
      'agentSpaceId': ?agentSpaceId,
      'defaultModel':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultModelResponse,
            Map<String, dynamic>
          >(defaultModel, (value) => value.toMap()),
      'incidentManagementConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IncidentManagementConfigurationResponse,
            Map<String, dynamic>
          >(incidentManagementConfiguration, (value) => value.toMap()),
      'knowledgeGraphConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            KnowledgeGraphConfigurationResponse,
            Map<String, dynamic>
          >(knowledgeGraphConfiguration, (value) => value.toMap()),
      'logConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigurationResponse,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'powerState': powerState,
      'provisioningState': provisioningState,
      'runningState': runningState,
      'upgradeChannel': ?upgradeChannel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionConfiguration: pulumi.decodeOptionalObjectInput(
        map['actionConfiguration'],
        ActionConfigurationResponse.fromMap,
      ),
      agentEndpoint: pulumi.decodeInput(
        map['agentEndpoint'],
        pulumi.decodeString,
      ),
      agentIdentity: pulumi.decodeOptionalObjectInput(
        map['agentIdentity'],
        AgentIdentityResponse.fromMap,
      ),
      agentSpaceId: pulumi.decodeOptionalInput(
        map['agentSpaceId'],
        pulumi.decodeString,
      ),
      defaultModel: pulumi.decodeOptionalObjectInput(
        map['defaultModel'],
        DefaultModelResponse.fromMap,
      ),
      incidentManagementConfiguration: pulumi.decodeOptionalObjectInput(
        map['incidentManagementConfiguration'],
        IncidentManagementConfigurationResponse.fromMap,
      ),
      knowledgeGraphConfiguration: pulumi.decodeOptionalObjectInput(
        map['knowledgeGraphConfiguration'],
        KnowledgeGraphConfigurationResponse.fromMap,
      ),
      logConfiguration: pulumi.decodeOptionalObjectInput(
        map['logConfiguration'],
        LogConfigurationResponse.fromMap,
      ),
      powerState: pulumi.decodeInput(map['powerState'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runningState: pulumi.decodeInput(
        map['runningState'],
        pulumi.decodeString,
      ),
      upgradeChannel: pulumi.decodeOptionalInput(
        map['upgradeChannel'],
        pulumi.decodeString,
      ),
    );
  }
}
