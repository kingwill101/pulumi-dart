import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_configure_cvm_job_properties_response.dart';
import 'hci_configure_sdn_integration_job_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getClusterJob.
class const GetClusterJobResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource-specific properties for this resource.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetClusterJobResultPropertiesUnion? get propertiesValue => pulumi
      .decodeOptional(properties, GetClusterJobResultPropertiesUnion.fromValue);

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

/// Typed variants selected by the 'jobType' wire property.
sealed class GetClusterJobResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetClusterJobResultPropertiesUnion item => item,
    HciConfigureCvmJobPropertiesResponse item =>
      GetClusterJobResultPropertiesUnionAsHciConfigureCvmJobPropertiesResponse(
        item,
      ),
    HciConfigureSdnIntegrationJobPropertiesResponse item =>
      GetClusterJobResultPropertiesUnionAsHciConfigureSdnIntegrationJobPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetClusterJobResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetClusterJobResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'ConfigureCVM' =>
      GetClusterJobResultPropertiesUnionAsHciConfigureCvmJobPropertiesResponse(
        HciConfigureCvmJobPropertiesResponse.fromMap(map),
      ),
    'ConfigureSdnIntegration' =>
      GetClusterJobResultPropertiesUnionAsHciConfigureSdnIntegrationJobPropertiesResponse(
        HciConfigureSdnIntegrationJobPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetClusterJobResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetClusterJobResultPropertiesUnionAsHciConfigureCvmJobPropertiesResponse(
  final HciConfigureCvmJobPropertiesResponse value,
) extends GetClusterJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'ConfigureCVM', ...value.toMap()};
}

final class const GetClusterJobResultPropertiesUnionAsHciConfigureSdnIntegrationJobPropertiesResponse(
  final HciConfigureSdnIntegrationJobPropertiesResponse value,
) extends GetClusterJobResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobType': 'ConfigureSdnIntegration',
    ...value.toMap(),
  };
}
