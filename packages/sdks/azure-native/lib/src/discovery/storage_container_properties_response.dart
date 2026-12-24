import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_net_app_files_store_response.dart';
import 'azure_storage_blob_store_response.dart';

/// Storage Container properties
class const StorageContainerPropertiesResponse({
  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Storage store properties
  required final pulumi.Input<dynamic> storageStore,
}) {
  /// Typed view of [storageStore].
  pulumi.Output<StorageContainerPropertiesResponseStorageStoreUnion>
  get storageStoreValue => pulumi
      .decodeUnionInput<StorageContainerPropertiesResponseStorageStoreUnion>(
        storageStore,
        StorageContainerPropertiesResponseStorageStoreUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'storageStore': storageStore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageStore: pulumi.decodeInput(map['storageStore'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'kind' wire property.
sealed class StorageContainerPropertiesResponseStorageStoreUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StorageContainerPropertiesResponseStorageStoreUnion item => item,
    AzureNetAppFilesStoreResponse item =>
      StorageContainerPropertiesResponseStorageStoreUnionAsAzureNetAppFilesStoreResponse(
        item,
      ),
    AzureStorageBlobStoreResponse item =>
      StorageContainerPropertiesResponseStorageStoreUnionAsAzureStorageBlobStoreResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StorageContainerPropertiesResponseStorageStoreUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StorageContainerPropertiesResponseStorageStoreUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'AzureNetAppFiles' =>
      StorageContainerPropertiesResponseStorageStoreUnionAsAzureNetAppFilesStoreResponse(
        AzureNetAppFilesStoreResponse.fromMap(map),
      ),
    'AzureStorageBlob' =>
      StorageContainerPropertiesResponseStorageStoreUnionAsAzureStorageBlobStoreResponse(
        AzureStorageBlobStoreResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StorageContainerPropertiesResponseStorageStoreUnion discriminator',
    ),
  };
}

final class const StorageContainerPropertiesResponseStorageStoreUnionAsAzureNetAppFilesStoreResponse(
  final AzureNetAppFilesStoreResponse value,
) extends StorageContainerPropertiesResponseStorageStoreUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AzureNetAppFiles',
    ...value.toMap(),
  };
}

final class const StorageContainerPropertiesResponseStorageStoreUnionAsAzureStorageBlobStoreResponse(
  final AzureStorageBlobStoreResponse value,
) extends StorageContainerPropertiesResponseStorageStoreUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AzureStorageBlob',
    ...value.toMap(),
  };
}
