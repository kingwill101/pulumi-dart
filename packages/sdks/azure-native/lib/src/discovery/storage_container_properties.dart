import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_net_app_files_store.dart';
import 'azure_storage_blob_store.dart';

/// Storage Container properties
class const StorageContainerProperties({
  /// Storage store properties
  required final pulumi.Input<dynamic> storageStore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'storageStore': storageStore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      storageStore: pulumi.decodeInput(map['storageStore'], (value) => value),
    );
  }
}

/// Typed variants selected by the 'kind' wire property.
sealed class StorageContainerPropertiesStorageStoreUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'AzureNetAppFiles' =>
      StorageContainerPropertiesStorageStoreUnionAsAzureNetAppFilesStore(
        AzureNetAppFilesStore.fromMap(map),
      ),
    'AzureStorageBlob' =>
      StorageContainerPropertiesStorageStoreUnionAsAzureStorageBlobStore(
        AzureStorageBlobStore.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StorageContainerPropertiesStorageStoreUnion discriminator',
    ),
  };
}

final class const StorageContainerPropertiesStorageStoreUnionAsAzureNetAppFilesStore(
  final AzureNetAppFilesStore value,
) extends StorageContainerPropertiesStorageStoreUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AzureNetAppFiles',
    ...value.toMap(),
  };
}

final class const StorageContainerPropertiesStorageStoreUnionAsAzureStorageBlobStore(
  final AzureStorageBlobStore value,
) extends StorageContainerPropertiesStorageStoreUnion {
  @override
  Map<String, dynamic> toMap() => {
    'kind': 'AzureStorageBlob',
    ...value.toMap(),
  };
}
