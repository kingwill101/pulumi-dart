import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_safety_endpoint_deployment_resource_properties.dart';
import 'managed_online_endpoint_deployment_resource_properties.dart';
import 'open_aiendpoint_deployment_resource_properties.dart';
import 'speech_endpoint_deployment_resource_properties.dart';

/// {@template pulumi_machinelearningservices_connection_deployment_args_doc}
/// The set of arguments for ConnectionDeployment.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_connection_deployment_args_doc}
class const ConnectionDeploymentArgs({
  /// Friendly name of the workspace connection
  required final pulumi.Input<String> connectionName,

  /// Name of the deployment resource
  final pulumi.Input<String?>? deploymentName,
  required final pulumi.Input<dynamic> properties,

  /// Api version used by proxy call
  final pulumi.Input<String?>? proxyApiVersion,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ConnectionDeploymentArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<ConnectionDeploymentArgsPropertiesUnion>(
        properties,
        ConnectionDeploymentArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'deploymentName': ?deploymentName,
      'properties': properties,
      'proxyApiVersion': ?proxyApiVersion,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      proxyApiVersion: pulumi.decodeOptionalInput(
        map['proxyApiVersion'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ConnectionDeploymentArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectionDeploymentArgsPropertiesUnion item => item,
    ContentSafetyEndpointDeploymentResourceProperties item =>
      ConnectionDeploymentArgsPropertiesUnionAsContentSafetyEndpointDeploymentResourceProperties(
        item,
      ),
    OpenAIEndpointDeploymentResourceProperties item =>
      ConnectionDeploymentArgsPropertiesUnionAsOpenAIEndpointDeploymentResourceProperties(
        item,
      ),
    SpeechEndpointDeploymentResourceProperties item =>
      ConnectionDeploymentArgsPropertiesUnionAsSpeechEndpointDeploymentResourceProperties(
        item,
      ),
    ManagedOnlineEndpointDeploymentResourceProperties item =>
      ConnectionDeploymentArgsPropertiesUnionAsManagedOnlineEndpointDeploymentResourceProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConnectionDeploymentArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConnectionDeploymentArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Azure.ContentSafety' =>
      ConnectionDeploymentArgsPropertiesUnionAsContentSafetyEndpointDeploymentResourceProperties(
        ContentSafetyEndpointDeploymentResourceProperties.fromMap(map),
      ),
    'Azure.OpenAI' =>
      ConnectionDeploymentArgsPropertiesUnionAsOpenAIEndpointDeploymentResourceProperties(
        OpenAIEndpointDeploymentResourceProperties.fromMap(map),
      ),
    'Azure.Speech' =>
      ConnectionDeploymentArgsPropertiesUnionAsSpeechEndpointDeploymentResourceProperties(
        SpeechEndpointDeploymentResourceProperties.fromMap(map),
      ),
    'managedOnlineEndpoint' =>
      ConnectionDeploymentArgsPropertiesUnionAsManagedOnlineEndpointDeploymentResourceProperties(
        ManagedOnlineEndpointDeploymentResourceProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectionDeploymentArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ConnectionDeploymentArgsPropertiesUnionAsContentSafetyEndpointDeploymentResourceProperties(
  final ContentSafetyEndpointDeploymentResourceProperties value,
) extends ConnectionDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Azure.ContentSafety',
    ...value.toMap(),
  };
}

final class const ConnectionDeploymentArgsPropertiesUnionAsOpenAIEndpointDeploymentResourceProperties(
  final OpenAIEndpointDeploymentResourceProperties value,
) extends ConnectionDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Azure.OpenAI', ...value.toMap()};
}

final class const ConnectionDeploymentArgsPropertiesUnionAsSpeechEndpointDeploymentResourceProperties(
  final SpeechEndpointDeploymentResourceProperties value,
) extends ConnectionDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Azure.Speech', ...value.toMap()};
}

final class const ConnectionDeploymentArgsPropertiesUnionAsManagedOnlineEndpointDeploymentResourceProperties(
  final ManagedOnlineEndpointDeploymentResourceProperties value,
) extends ConnectionDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'managedOnlineEndpoint',
    ...value.toMap(),
  };
}
