import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_storage_blob_container_endpoint_properties.dart';
import 'azure_storage_smb_file_share_endpoint_properties.dart';
import 'nfs_mount_endpoint_properties.dart';
import 'smb_mount_endpoint_properties.dart';

/// {@template pulumi_storagemover_endpoint_args_doc}
/// The set of arguments for Endpoint.
/// {@endtemplate}
/// {@macro pulumi_storagemover_endpoint_args_doc}
class const EndpointArgs({
  /// The name of the Endpoint resource.
  final pulumi.Input<String?>? endpointName,

  /// The resource specific properties for the Storage Mover resource.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Storage Mover resource.
  required final pulumi.Input<String> storageMoverName,
}) {
  /// Typed view of [properties].
  pulumi.Output<EndpointArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<EndpointArgsPropertiesUnion>(
        properties,
        EndpointArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': ?endpointName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
      'storageMoverName': storageMoverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageMoverName: pulumi.decodeInput(
        map['storageMoverName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'endpointType' wire property.
sealed class EndpointArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EndpointArgsPropertiesUnion item => item,
    AzureStorageBlobContainerEndpointProperties item =>
      EndpointArgsPropertiesUnionAsAzureStorageBlobContainerEndpointProperties(
        item,
      ),
    AzureStorageSmbFileShareEndpointProperties item =>
      EndpointArgsPropertiesUnionAsAzureStorageSmbFileShareEndpointProperties(
        item,
      ),
    NfsMountEndpointProperties item =>
      EndpointArgsPropertiesUnionAsNfsMountEndpointProperties(item),
    SmbMountEndpointProperties item =>
      EndpointArgsPropertiesUnionAsSmbMountEndpointProperties(item),
    Map map => pulumi.decodeObject(map, EndpointArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid EndpointArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['endpointType']) {
    'AzureStorageBlobContainer' =>
      EndpointArgsPropertiesUnionAsAzureStorageBlobContainerEndpointProperties(
        AzureStorageBlobContainerEndpointProperties.fromMap(map),
      ),
    'AzureStorageSmbFileShare' =>
      EndpointArgsPropertiesUnionAsAzureStorageSmbFileShareEndpointProperties(
        AzureStorageSmbFileShareEndpointProperties.fromMap(map),
      ),
    'NfsMount' => EndpointArgsPropertiesUnionAsNfsMountEndpointProperties(
      NfsMountEndpointProperties.fromMap(map),
    ),
    'SmbMount' => EndpointArgsPropertiesUnionAsSmbMountEndpointProperties(
      SmbMountEndpointProperties.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown EndpointArgsPropertiesUnion discriminator',
    ),
  };
}

final class const EndpointArgsPropertiesUnionAsAzureStorageBlobContainerEndpointProperties(
  final AzureStorageBlobContainerEndpointProperties value,
) extends EndpointArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureStorageBlobContainer',
    ...value.toMap(),
  };
}

final class const EndpointArgsPropertiesUnionAsAzureStorageSmbFileShareEndpointProperties(
  final AzureStorageSmbFileShareEndpointProperties value,
) extends EndpointArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'AzureStorageSmbFileShare',
    ...value.toMap(),
  };
}

final class const EndpointArgsPropertiesUnionAsNfsMountEndpointProperties(
  final NfsMountEndpointProperties value,
) extends EndpointArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'NfsMount',
    ...value.toMap(),
  };
}

final class const EndpointArgsPropertiesUnionAsSmbMountEndpointProperties(
  final SmbMountEndpointProperties value,
) extends EndpointArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'endpointType': 'SmbMount',
    ...value.toMap(),
  };
}
