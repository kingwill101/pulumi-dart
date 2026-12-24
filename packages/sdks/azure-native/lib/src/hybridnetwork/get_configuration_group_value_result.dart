import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_value_with_secrets_response.dart';
import 'configuration_value_without_secrets_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConfigurationGroupValue.
class const GetConfigurationGroupValueResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Hybrid configuration group value properties.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetConfigurationGroupValueResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetConfigurationGroupValueResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
sealed class GetConfigurationGroupValueResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetConfigurationGroupValueResultPropertiesUnion item => item,
    ConfigurationValueWithoutSecretsResponse item =>
      GetConfigurationGroupValueResultPropertiesUnionAsConfigurationValueWithoutSecretsResponse(
        item,
      ),
    ConfigurationValueWithSecretsResponse item =>
      GetConfigurationGroupValueResultPropertiesUnionAsConfigurationValueWithSecretsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetConfigurationGroupValueResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetConfigurationGroupValueResultPropertiesUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['configurationType']) {
    'Open' =>
      GetConfigurationGroupValueResultPropertiesUnionAsConfigurationValueWithoutSecretsResponse(
        ConfigurationValueWithoutSecretsResponse.fromMap(map),
      ),
    'Secret' =>
      GetConfigurationGroupValueResultPropertiesUnionAsConfigurationValueWithSecretsResponse(
        ConfigurationValueWithSecretsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetConfigurationGroupValueResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetConfigurationGroupValueResultPropertiesUnionAsConfigurationValueWithoutSecretsResponse(
  final ConfigurationValueWithoutSecretsResponse value,
) extends GetConfigurationGroupValueResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Open',
    ...value.toMap(),
  };
}

final class const GetConfigurationGroupValueResultPropertiesUnionAsConfigurationValueWithSecretsResponse(
  final ConfigurationValueWithSecretsResponse value,
) extends GetConfigurationGroupValueResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'configurationType': 'Secret',
    ...value.toMap(),
  };
}
