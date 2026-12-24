import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_safety_endpoint_deployment_resource_properties_response.dart';
import 'managed_online_endpoint_deployment_resource_properties_response.dart';
import 'open_aiendpoint_deployment_resource_properties_response.dart';
import 'speech_endpoint_deployment_resource_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getEndpointDeployment.
class const GetEndpointDeploymentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetEndpointDeploymentResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetEndpointDeploymentResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetEndpointDeploymentResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetEndpointDeploymentResultPropertiesUnion item => item,
    ContentSafetyEndpointDeploymentResourcePropertiesResponse item =>
      GetEndpointDeploymentResultPropertiesUnionAsContentSafetyEndpointDeploymentResourcePropertiesResponse(
        item,
      ),
    OpenAIEndpointDeploymentResourcePropertiesResponse item =>
      GetEndpointDeploymentResultPropertiesUnionAsOpenAIEndpointDeploymentResourcePropertiesResponse(
        item,
      ),
    SpeechEndpointDeploymentResourcePropertiesResponse item =>
      GetEndpointDeploymentResultPropertiesUnionAsSpeechEndpointDeploymentResourcePropertiesResponse(
        item,
      ),
    ManagedOnlineEndpointDeploymentResourcePropertiesResponse item =>
      GetEndpointDeploymentResultPropertiesUnionAsManagedOnlineEndpointDeploymentResourcePropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetEndpointDeploymentResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetEndpointDeploymentResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Azure.ContentSafety' =>
      GetEndpointDeploymentResultPropertiesUnionAsContentSafetyEndpointDeploymentResourcePropertiesResponse(
        ContentSafetyEndpointDeploymentResourcePropertiesResponse.fromMap(map),
      ),
    'Azure.OpenAI' =>
      GetEndpointDeploymentResultPropertiesUnionAsOpenAIEndpointDeploymentResourcePropertiesResponse(
        OpenAIEndpointDeploymentResourcePropertiesResponse.fromMap(map),
      ),
    'Azure.Speech' =>
      GetEndpointDeploymentResultPropertiesUnionAsSpeechEndpointDeploymentResourcePropertiesResponse(
        SpeechEndpointDeploymentResourcePropertiesResponse.fromMap(map),
      ),
    'managedOnlineEndpoint' =>
      GetEndpointDeploymentResultPropertiesUnionAsManagedOnlineEndpointDeploymentResourcePropertiesResponse(
        ManagedOnlineEndpointDeploymentResourcePropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetEndpointDeploymentResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetEndpointDeploymentResultPropertiesUnionAsContentSafetyEndpointDeploymentResourcePropertiesResponse(
  final ContentSafetyEndpointDeploymentResourcePropertiesResponse value,
) extends GetEndpointDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Azure.ContentSafety',
    ...value.toMap(),
  };
}

final class const GetEndpointDeploymentResultPropertiesUnionAsOpenAIEndpointDeploymentResourcePropertiesResponse(
  final OpenAIEndpointDeploymentResourcePropertiesResponse value,
) extends GetEndpointDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Azure.OpenAI', ...value.toMap()};
}

final class const GetEndpointDeploymentResultPropertiesUnionAsSpeechEndpointDeploymentResourcePropertiesResponse(
  final SpeechEndpointDeploymentResourcePropertiesResponse value,
) extends GetEndpointDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Azure.Speech', ...value.toMap()};
}

final class const GetEndpointDeploymentResultPropertiesUnionAsManagedOnlineEndpointDeploymentResourcePropertiesResponse(
  final ManagedOnlineEndpointDeploymentResourcePropertiesResponse value,
) extends GetEndpointDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'managedOnlineEndpoint',
    ...value.toMap(),
  };
}
