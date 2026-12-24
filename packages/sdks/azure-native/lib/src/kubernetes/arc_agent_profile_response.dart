// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_error_response.dart';
import 'system_component_response.dart';

/// Defines the Arc Agent properties for the clusters.
class ArcAgentProfileResponse {
  /// Indicates whether the Arc agents on the be upgraded automatically to the latest version. Defaults to Enabled.
  final pulumi.Input<String?>? agentAutoUpgrade;

  /// List of system extensions can be installed on the cluster resource.
  final pulumi.Input<List<AgentErrorResponse>?>? agentErrors;

  /// Version of the Arc agents to be installed on the cluster resource
  final pulumi.Input<String?>? desiredAgentVersion;

  /// List of system extensions can be installed on the cluster resource.
  final pulumi.Input<List<SystemComponentResponse>?>? systemComponents;

  /// Creates a new [ArcAgentProfileResponse].
  /// [agentAutoUpgrade] Indicates whether the Arc agents on the be upgraded automatically to the latest version. Defaults to Enabled.
  /// [agentErrors] List of system extensions can be installed on the cluster resource.
  /// [desiredAgentVersion] Version of the Arc agents to be installed on the cluster resource
  /// [systemComponents] List of system extensions can be installed on the cluster resource.
  new({
    pulumi.Input<String?>? agentAutoUpgrade,
    this.agentErrors,
    this.desiredAgentVersion,
    this.systemComponents,
  }) : agentAutoUpgrade = agentAutoUpgrade ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentAutoUpgrade': ?agentAutoUpgrade,
      'agentErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentErrorResponse>,
            List<Map<String, dynamic>>
          >(
            agentErrors,
            (value) =>
                pulumi.Input.encodeList<
                  AgentErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'desiredAgentVersion': ?desiredAgentVersion,
      'systemComponents':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemComponentResponse>,
            List<Map<String, dynamic>>
          >(
            systemComponents,
            (value) =>
                pulumi.Input.encodeList<
                  SystemComponentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentAutoUpgrade: pulumi.decodeOptionalInput(
        map['agentAutoUpgrade'],
        pulumi.decodeString,
      ),
      agentErrors: pulumi.decodeOptionalInput(
        map['agentErrors'],
        (value) => pulumi.decodeObjectList(value, AgentErrorResponse.fromMap),
      ),
      desiredAgentVersion: pulumi.decodeOptionalInput(
        map['desiredAgentVersion'],
        pulumi.decodeString,
      ),
      systemComponents: pulumi.decodeOptionalInput(
        map['systemComponents'],
        (value) =>
            pulumi.decodeObjectList(value, SystemComponentResponse.fromMap),
      ),
    );
  }
}
