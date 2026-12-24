import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_safety_endpoint_deployment_resource_properties_response.dart';
import 'managed_online_endpoint_deployment_resource_properties_response.dart';
import 'open_aiendpoint_deployment_resource_properties_response.dart';
import 'speech_endpoint_deployment_resource_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnectionDeployment.
class const GetConnectionDeploymentResult({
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
  GetConnectionDeploymentResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetConnectionDeploymentResultPropertiesUnion.fromValue,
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
sealed class GetConnectionDeploymentResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetConnectionDeploymentResultPropertiesUnion item => item,
    ContentSafetyEndpointDeploymentResourcePropertiesResponse item =>
      GetConnectionDeploymentResultPropertiesUnionAsContentSafetyEndpointDeploymentResourcePropertiesResponse(
        item,
      ),
    OpenAIEndpointDeploymentResourcePropertiesResponse item =>
      GetConnectionDeploymentResultPropertiesUnionAsOpenAIEndpointDeploymentResourcePropertiesResponse(
        item,
      ),
    SpeechEndpointDeploymentResourcePropertiesResponse item =>
      GetConnectionDeploymentResultPropertiesUnionAsSpeechEndpointDeploymentResourcePropertiesResponse(
        item,
      ),
    ManagedOnlineEndpointDeploymentResourcePropertiesResponse item =>
      GetConnectionDeploymentResultPropertiesUnionAsManagedOnlineEndpointDeploymentResourcePropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetConnectionDeploymentResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetConnectionDeploymentResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Azure.ContentSafety' =>
      GetConnectionDeploymentResultPropertiesUnionAsContentSafetyEndpointDeploymentResourcePropertiesResponse(
        ContentSafetyEndpointDeploymentResourcePropertiesResponse.fromMap(map),
      ),
    'Azure.OpenAI' =>
      GetConnectionDeploymentResultPropertiesUnionAsOpenAIEndpointDeploymentResourcePropertiesResponse(
        OpenAIEndpointDeploymentResourcePropertiesResponse.fromMap(map),
      ),
    'Azure.Speech' =>
      GetConnectionDeploymentResultPropertiesUnionAsSpeechEndpointDeploymentResourcePropertiesResponse(
        SpeechEndpointDeploymentResourcePropertiesResponse.fromMap(map),
      ),
    'managedOnlineEndpoint' =>
      GetConnectionDeploymentResultPropertiesUnionAsManagedOnlineEndpointDeploymentResourcePropertiesResponse(
        ManagedOnlineEndpointDeploymentResourcePropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetConnectionDeploymentResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetConnectionDeploymentResultPropertiesUnionAsContentSafetyEndpointDeploymentResourcePropertiesResponse(
  final ContentSafetyEndpointDeploymentResourcePropertiesResponse value,
) extends GetConnectionDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'Azure.ContentSafety',
    ...value.toMap(),
  };
}

final class const GetConnectionDeploymentResultPropertiesUnionAsOpenAIEndpointDeploymentResourcePropertiesResponse(
  final OpenAIEndpointDeploymentResourcePropertiesResponse value,
) extends GetConnectionDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Azure.OpenAI', ...value.toMap()};
}

final class const GetConnectionDeploymentResultPropertiesUnionAsSpeechEndpointDeploymentResourcePropertiesResponse(
  final SpeechEndpointDeploymentResourcePropertiesResponse value,
) extends GetConnectionDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Azure.Speech', ...value.toMap()};
}

final class const GetConnectionDeploymentResultPropertiesUnionAsManagedOnlineEndpointDeploymentResourcePropertiesResponse(
  final ManagedOnlineEndpointDeploymentResourcePropertiesResponse value,
) extends GetConnectionDeploymentResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'managedOnlineEndpoint',
    ...value.toMap(),
  };
}
