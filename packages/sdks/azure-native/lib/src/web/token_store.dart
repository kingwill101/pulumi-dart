// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_storage_token_store.dart';
import 'file_system_token_store.dart';

/// The configuration settings of the token store.
class const TokenStore({
  /// The configuration settings of the storage of the tokens if blob storage is used.
  final pulumi.Input<BlobStorageTokenStore?>? azureBlobStorage,

  /// &lt;code&gt;true&lt;/code&gt; to durably store platform-specific security tokens that are obtained during login flows; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// The default is &lt;code&gt;false&lt;/code&gt;.
  final pulumi.Input<bool?>? enabled,

  /// The configuration settings of the storage of the tokens if a file system is used.
  final pulumi.Input<FileSystemTokenStore?>? fileSystem,

  /// The number of hours after session token expiration that a session token can be used to
  /// call the token refresh API. The default is 72 hours.
  final pulumi.Input<double?>? tokenRefreshExtensionHours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            BlobStorageTokenStore,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'enabled': ?enabled,
      'fileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            FileSystemTokenStore,
            Map<String, dynamic>
          >(fileSystem, (value) => value.toMap()),
      'tokenRefreshExtensionHours': ?tokenRefreshExtensionHours,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        BlobStorageTokenStore.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      fileSystem: pulumi.decodeOptionalObjectInput(
        map['fileSystem'],
        FileSystemTokenStore.fromMap,
      ),
      tokenRefreshExtensionHours: pulumi.decodeOptionalInput(
        map['tokenRefreshExtensionHours'],
        pulumi.decodeNumber,
      ),
    );
  }
}
