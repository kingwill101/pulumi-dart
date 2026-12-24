// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_protocol_version.dart';
import 'versioned_agent_reference.dart';

/// Represents a hosted agent deployment where the underlying infrastructure is owned by the platform.
class const HostedAgentDeployment({
  /// Returns a flat list of agent:version deployed in this deployment.
  final pulumi.Input<List<VersionedAgentReference>?>? agents,

  /// Gets or sets the unique identifier of the deployment.
  final pulumi.Input<String?>? deploymentId,

  /// Specifies the type of deployment for an agent, indicating how the underlying compute and network infrastructure is managed.
  /// Expected value is 'Hosted'.
  required final pulumi.Input<String> deploymentType,

  /// The asset description text.
  final pulumi.Input<String?>? description,

  /// Gets or sets the display name of the deployment.
  final pulumi.Input<String?>? displayName,

  /// Gets or sets the maximum number of replicas for this hosted deployment.
  final pulumi.Input<int?>? maxReplicas,

  /// Gets or sets the minimum number of replicas for this hosted deployment.
  final pulumi.Input<int?>? minReplicas,

  /// Gets or sets the supported protocol types and versions exposed by this deployment.
  final pulumi.Input<List<AgentProtocolVersion>?>? protocols,

  /// Gets or sets the current operational state of the deployment (and, intrinsically, of the comprising agents).
  final pulumi.Input<dynamic>? state,

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agents':
          ?pulumi.Input.mapOptionalInputValue<
            List<VersionedAgentReference>,
            List<Map<String, dynamic>>
          >(
            agents,
            (value) =>
                pulumi.Input.encodeList<
                  VersionedAgentReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deploymentId': ?deploymentId,
      'deploymentType': deploymentType,
      'description': ?description,
      'displayName': ?displayName,
      'maxReplicas': ?maxReplicas,
      'minReplicas': ?minReplicas,
      'protocols':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentProtocolVersion>,
            List<Map<String, dynamic>>
          >(
            protocols,
            (value) =>
                pulumi.Input.encodeList<
                  AgentProtocolVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agents: pulumi.decodeOptionalInput(
        map['agents'],
        (value) =>
            pulumi.decodeObjectList(value, VersionedAgentReference.fromMap),
      ),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      maxReplicas: pulumi.decodeOptionalInput(
        map['maxReplicas'],
        pulumi.decodeInt,
      ),
      minReplicas: pulumi.decodeOptionalInput(
        map['minReplicas'],
        pulumi.decodeInt,
      ),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeObjectList(value, AgentProtocolVersion.fromMap),
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
