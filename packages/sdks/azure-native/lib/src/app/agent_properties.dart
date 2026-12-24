// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_configuration.dart';
import 'agent_identity.dart';
import 'default_model.dart';
import 'incident_management_configuration.dart';
import 'knowledge_graph_configuration.dart';
import 'log_configuration.dart';

/// Properties of the Agent
class const AgentProperties({
  /// Configuration for action
  final pulumi.Input<ActionConfiguration?>? actionConfiguration,

  /// Agent identity configuration for accessing resources
  final pulumi.Input<AgentIdentity?>? agentIdentity,

  /// The agent space ID referenced by the agent
  final pulumi.Input<String?>? agentSpaceId,

  /// Default AI model configuration for the agent
  final pulumi.Input<DefaultModel?>? defaultModel,

  /// Incident management configurations
  final pulumi.Input<IncidentManagementConfiguration?>?
  incidentManagementConfiguration,

  /// Knowledge graph configuration for agent
  final pulumi.Input<KnowledgeGraphConfiguration?>? knowledgeGraphConfiguration,

  /// Log configurations
  final pulumi.Input<LogConfiguration?>? logConfiguration,

  /// The upgrade channel of the agent
  final pulumi.Input<dynamic>? upgradeChannel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ActionConfiguration,
            Map<String, dynamic>
          >(actionConfiguration, (value) => value.toMap()),
      'agentIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            AgentIdentity,
            Map<String, dynamic>
          >(agentIdentity, (value) => value.toMap()),
      'agentSpaceId': ?agentSpaceId,
      'defaultModel':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultModel,
            Map<String, dynamic>
          >(defaultModel, (value) => value.toMap()),
      'incidentManagementConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IncidentManagementConfiguration,
            Map<String, dynamic>
          >(incidentManagementConfiguration, (value) => value.toMap()),
      'knowledgeGraphConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            KnowledgeGraphConfiguration,
            Map<String, dynamic>
          >(knowledgeGraphConfiguration, (value) => value.toMap()),
      'logConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfiguration,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'upgradeChannel': ?upgradeChannel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionConfiguration: pulumi.decodeOptionalObjectInput(
        map['actionConfiguration'],
        ActionConfiguration.fromMap,
      ),
      agentIdentity: pulumi.decodeOptionalObjectInput(
        map['agentIdentity'],
        AgentIdentity.fromMap,
      ),
      agentSpaceId: pulumi.decodeOptionalInput(
        map['agentSpaceId'],
        pulumi.decodeString,
      ),
      defaultModel: pulumi.decodeOptionalObjectInput(
        map['defaultModel'],
        DefaultModel.fromMap,
      ),
      incidentManagementConfiguration: pulumi.decodeOptionalObjectInput(
        map['incidentManagementConfiguration'],
        IncidentManagementConfiguration.fromMap,
      ),
      knowledgeGraphConfiguration: pulumi.decodeOptionalObjectInput(
        map['knowledgeGraphConfiguration'],
        KnowledgeGraphConfiguration.fromMap,
      ),
      logConfiguration: pulumi.decodeOptionalObjectInput(
        map['logConfiguration'],
        LogConfiguration.fromMap,
      ),
      upgradeChannel: pulumi.decodeOptionalInput(
        map['upgradeChannel'],
        (value) => value,
      ),
    );
  }
}
