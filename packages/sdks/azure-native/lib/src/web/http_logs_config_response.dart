// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_storage_http_logs_config_response.dart';
import 'file_system_http_logs_config_response.dart';

/// Http logs configuration.
class const HttpLogsConfigResponse({
  /// Http logs to azure blob storage configuration.
  final pulumi.Input<AzureBlobStorageHttpLogsConfigResponse?>? azureBlobStorage,

  /// Http logs to file system configuration.
  final pulumi.Input<FileSystemHttpLogsConfigResponse?>? fileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBlobStorageHttpLogsConfigResponse,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'fileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            FileSystemHttpLogsConfigResponse,
            Map<String, dynamic>
          >(fileSystem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        AzureBlobStorageHttpLogsConfigResponse.fromMap,
      ),
      fileSystem: pulumi.decodeOptionalObjectInput(
        map['fileSystem'],
        FileSystemHttpLogsConfigResponse.fromMap,
      ),
    );
  }
}
