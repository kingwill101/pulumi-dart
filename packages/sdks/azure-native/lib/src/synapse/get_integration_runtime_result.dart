import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_integration_runtime_response.dart';
import 'self_hosted_integration_runtime_response.dart';

/// Result data returned by getIntegrationRuntime.
class const GetIntegrationRuntimeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource Etag.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Integration runtime properties.
  final dynamic properties,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetIntegrationRuntimeResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetIntegrationRuntimeResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetIntegrationRuntimeResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetIntegrationRuntimeResultPropertiesUnion item => item,
    ManagedIntegrationRuntimeResponse item =>
      GetIntegrationRuntimeResultPropertiesUnionAsManagedIntegrationRuntimeResponse(
        item,
      ),
    SelfHostedIntegrationRuntimeResponse item =>
      GetIntegrationRuntimeResultPropertiesUnionAsSelfHostedIntegrationRuntimeResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetIntegrationRuntimeResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetIntegrationRuntimeResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Managed' =>
      GetIntegrationRuntimeResultPropertiesUnionAsManagedIntegrationRuntimeResponse(
        ManagedIntegrationRuntimeResponse.fromMap(map),
      ),
    'SelfHosted' =>
      GetIntegrationRuntimeResultPropertiesUnionAsSelfHostedIntegrationRuntimeResponse(
        SelfHostedIntegrationRuntimeResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetIntegrationRuntimeResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetIntegrationRuntimeResultPropertiesUnionAsManagedIntegrationRuntimeResponse(
  final ManagedIntegrationRuntimeResponse value,
) extends GetIntegrationRuntimeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Managed', ...value.toMap()};
}

final class const GetIntegrationRuntimeResultPropertiesUnionAsSelfHostedIntegrationRuntimeResponse(
  final SelfHostedIntegrationRuntimeResponse value,
) extends GetIntegrationRuntimeResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SelfHosted', ...value.toMap()};
}
