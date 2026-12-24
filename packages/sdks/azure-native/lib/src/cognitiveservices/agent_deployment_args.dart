import 'package:pulumi/pulumi.dart' as pulumi;

import 'hosted_agent_deployment.dart';
import 'managed_agent_deployment.dart';

/// {@template pulumi_cognitiveservices_agent_deployment_args_doc}
/// The set of arguments for AgentDeployment.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_agent_deployment_args_doc}
class const AgentDeploymentArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// The name of the application associated with the Cognitive Services Account
  required final pulumi.Input<String> appName,

  /// The name of the deployment associated with the Cognitive Services Account
  final pulumi.Input<String?>? deploymentName,

  /// The name of Cognitive Services account's project.
  required final pulumi.Input<String> projectName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<AgentDeploymentArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<AgentDeploymentArgsPropertiesUnion>(
        properties,
        AgentDeploymentArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'appName': appName,
      'deploymentName': ?deploymentName,
      'projectName': projectName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'deploymentType' wire property.
sealed class AgentDeploymentArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AgentDeploymentArgsPropertiesUnion item => item,
    HostedAgentDeployment item =>
      AgentDeploymentArgsPropertiesUnionAsHostedAgentDeployment(item),
    ManagedAgentDeployment item =>
      AgentDeploymentArgsPropertiesUnionAsManagedAgentDeployment(item),
    Map map => pulumi.decodeObject(
      map,
      AgentDeploymentArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AgentDeploymentArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['deploymentType']) {
    'Hosted' => AgentDeploymentArgsPropertiesUnionAsHostedAgentDeployment(
      HostedAgentDeployment.fromMap(map),
    ),
    'Managed' => AgentDeploymentArgsPropertiesUnionAsManagedAgentDeployment(
      ManagedAgentDeployment.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AgentDeploymentArgsPropertiesUnion discriminator',
    ),
  };
}

final class const AgentDeploymentArgsPropertiesUnionAsHostedAgentDeployment(
  final HostedAgentDeployment value,
) extends AgentDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'Hosted',
    ...value.toMap(),
  };
}

final class const AgentDeploymentArgsPropertiesUnionAsManagedAgentDeployment(
  final ManagedAgentDeployment value,
) extends AgentDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'deploymentType': 'Managed',
    ...value.toMap(),
  };
}
