import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_storage_blob_container_endpoint_properties_response.dart';
import 'azure_storage_smb_file_share_endpoint_properties_response.dart';
import 'nfs_mount_endpoint_properties_response.dart';
import 'smb_mount_endpoint_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getEndpoint.
class const GetEndpointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The resource specific properties for the Storage Mover resource.
  final dynamic properties,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [properties].
  GetEndpointResultPropertiesUnion? get propertiesValue => pulumi
      .decodeOptional(properties, GetEndpointResultPropertiesUnion.fromValue);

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

/// Typed variants selected by the 'endpointType' wire property.
sealed class GetEndpointResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetEndpointResultPropertiesUnion item => item,
    AzureStorageBlobContainerEndpointPropertiesResponse item =>
      GetEndpointResultPropertiesUnionAsAzureStorageBlobContainerEndpointPropertiesResponse(
        item,
      ),
    AzureStorageSmbFileShareEndpointPropertiesResponse item =>
      GetEndpointResultPropertiesUnionAsAzureStorageSmbFileShareEndpointPropertiesResponse(
        item,
      ),
    NfsMountEndpointPropertiesResponse item =>
      GetEndpointResultPropertiesUnionAsNfsMountEndpointPropertiesResponse(
        item,
      ),
    SmbMountEndpointPropertiesResponse item =>
      GetEndpointResultPropertiesUnionAsSmbMountEndpointPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetEndpointResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetEndpointResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'AzureStorageBlobContainer' =>
      GetEndpointResultPropertiesUnionAsAzureStorageBlobContainerEndpointPropertiesResponse(
        AzureStorageBlobContainerEndpointPropertiesResponse.fromMap(map),
      ),
    'AzureStorageSmbFileShare' =>
      GetEndpointResultPropertiesUnionAsAzureStorageSmbFileShareEndpointPropertiesResponse(
        AzureStorageSmbFileShareEndpointPropertiesResponse.fromMap(map),
      ),
    'NfsMount' =>
      GetEndpointResultPropertiesUnionAsNfsMountEndpointPropertiesResponse(
        NfsMountEndpointPropertiesResponse.fromMap(map),
      ),
    'SmbMount' =>
      GetEndpointResultPropertiesUnionAsSmbMountEndpointPropertiesResponse(
        SmbMountEndpointPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetEndpointResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetEndpointResultPropertiesUnionAsAzureStorageBlobContainerEndpointPropertiesResponse(
  final AzureStorageBlobContainerEndpointPropertiesResponse value,
) extends GetEndpointResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureStorageBlobContainer',
    ...value.toMap(),
  };
}

final class const GetEndpointResultPropertiesUnionAsAzureStorageSmbFileShareEndpointPropertiesResponse(
  final AzureStorageSmbFileShareEndpointPropertiesResponse value,
) extends GetEndpointResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureStorageSmbFileShare',
    ...value.toMap(),
  };
}

final class const GetEndpointResultPropertiesUnionAsNfsMountEndpointPropertiesResponse(
  final NfsMountEndpointPropertiesResponse value,
) extends GetEndpointResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'NfsMount',
    ...value.toMap(),
  };
}

final class const GetEndpointResultPropertiesUnionAsSmbMountEndpointPropertiesResponse(
  final SmbMountEndpointPropertiesResponse value,
) extends GetEndpointResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'SmbMount',
    ...value.toMap(),
  };
}
