import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'network_function_value_with_secrets_response.dart';
import 'network_function_value_without_secrets_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNetworkFunction.
class const GetNetworkFunctionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The managed identity of the network function.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Network function properties.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetNetworkFunctionResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetNetworkFunctionResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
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
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'configurationType' wire property.
sealed class GetNetworkFunctionResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetNetworkFunctionResultPropertiesUnion item => item,
    NetworkFunctionValueWithoutSecretsResponse item =>
      GetNetworkFunctionResultPropertiesUnionAsNetworkFunctionValueWithoutSecretsResponse(
        item,
      ),
    NetworkFunctionValueWithSecretsResponse item =>
      GetNetworkFunctionResultPropertiesUnionAsNetworkFunctionValueWithSecretsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetNetworkFunctionResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetNetworkFunctionResultPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['configurationType']) {
    'Open' =>
      GetNetworkFunctionResultPropertiesUnionAsNetworkFunctionValueWithoutSecretsResponse(
        NetworkFunctionValueWithoutSecretsResponse.fromMap(map),
      ),
    'Secret' =>
      GetNetworkFunctionResultPropertiesUnionAsNetworkFunctionValueWithSecretsResponse(
        NetworkFunctionValueWithSecretsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetNetworkFunctionResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetNetworkFunctionResultPropertiesUnionAsNetworkFunctionValueWithoutSecretsResponse(
  final NetworkFunctionValueWithoutSecretsResponse value,
) extends GetNetworkFunctionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Open',
    ...value.toMap(),
  };
}

final class const GetNetworkFunctionResultPropertiesUnionAsNetworkFunctionValueWithSecretsResponse(
  final NetworkFunctionValueWithSecretsResponse value,
) extends GetNetworkFunctionResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Secret',
    ...value.toMap(),
  };
}
