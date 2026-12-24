import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_safety_endpoint_deployment_resource_properties.dart';
import 'managed_online_endpoint_deployment_resource_properties.dart';
import 'open_aiendpoint_deployment_resource_properties.dart';
import 'speech_endpoint_deployment_resource_properties.dart';

/// {@template pulumi_machinelearningservices_endpoint_deployment_args_doc}
/// The set of arguments for EndpointDeployment.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_endpoint_deployment_args_doc}
class const EndpointDeploymentArgs({
  /// Name of the deployment resource
  final pulumi.Input<String?>? deploymentName,

  /// Name of the endpoint resource.
  required final pulumi.Input<String> endpointName,
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  /// Typed view of [properties].
  pulumi.Output<EndpointDeploymentArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<EndpointDeploymentArgsPropertiesUnion>(
        properties,
        EndpointDeploymentArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentName': ?deploymentName,
      'endpointName': endpointName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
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
sealed class EndpointDeploymentArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EndpointDeploymentArgsPropertiesUnion item => item,
    ContentSafetyEndpointDeploymentResourceProperties item =>
      EndpointDeploymentArgsPropertiesUnionAsContentSafetyEndpointDeploymentResourceProperties(
        item,
      ),
    OpenAIEndpointDeploymentResourceProperties item =>
      EndpointDeploymentArgsPropertiesUnionAsOpenAIEndpointDeploymentResourceProperties(
        item,
      ),
    SpeechEndpointDeploymentResourceProperties item =>
      EndpointDeploymentArgsPropertiesUnionAsSpeechEndpointDeploymentResourceProperties(
        item,
      ),
    ManagedOnlineEndpointDeploymentResourceProperties item =>
      EndpointDeploymentArgsPropertiesUnionAsManagedOnlineEndpointDeploymentResourceProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      EndpointDeploymentArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid EndpointDeploymentArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Azure.ContentSafety' =>
      EndpointDeploymentArgsPropertiesUnionAsContentSafetyEndpointDeploymentResourceProperties(
        ContentSafetyEndpointDeploymentResourceProperties.fromMap(map),
      ),
    'Azure.OpenAI' =>
      EndpointDeploymentArgsPropertiesUnionAsOpenAIEndpointDeploymentResourceProperties(
        OpenAIEndpointDeploymentResourceProperties.fromMap(map),
      ),
    'Azure.Speech' =>
      EndpointDeploymentArgsPropertiesUnionAsSpeechEndpointDeploymentResourceProperties(
        SpeechEndpointDeploymentResourceProperties.fromMap(map),
      ),
    'managedOnlineEndpoint' =>
      EndpointDeploymentArgsPropertiesUnionAsManagedOnlineEndpointDeploymentResourceProperties(
        ManagedOnlineEndpointDeploymentResourceProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown EndpointDeploymentArgsPropertiesUnion discriminator',
    ),
  };
}

final class const EndpointDeploymentArgsPropertiesUnionAsContentSafetyEndpointDeploymentResourceProperties(
  final ContentSafetyEndpointDeploymentResourceProperties value,
) extends EndpointDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Azure.ContentSafety',
    ...value.toMap(),
  };
}

final class const EndpointDeploymentArgsPropertiesUnionAsOpenAIEndpointDeploymentResourceProperties(
  final OpenAIEndpointDeploymentResourceProperties value,
) extends EndpointDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Azure.OpenAI', ...value.toMap()};
}

final class const EndpointDeploymentArgsPropertiesUnionAsSpeechEndpointDeploymentResourceProperties(
  final SpeechEndpointDeploymentResourceProperties value,
) extends EndpointDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Azure.Speech', ...value.toMap()};
}

final class const EndpointDeploymentArgsPropertiesUnionAsManagedOnlineEndpointDeploymentResourceProperties(
  final ManagedOnlineEndpointDeploymentResourceProperties value,
) extends EndpointDeploymentArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'managedOnlineEndpoint',
    ...value.toMap(),
  };
}
