// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_storage_application_logs_config_response.dart';
import 'azure_table_storage_application_logs_config_response.dart';
import 'file_system_application_logs_config_response.dart';

/// Application logs configuration.
class const ApplicationLogsConfigResponse({
  /// Application logs to blob storage configuration.
  final pulumi.Input<AzureBlobStorageApplicationLogsConfigResponse?>?
  azureBlobStorage,

  /// Application logs to azure table storage configuration.
  final pulumi.Input<AzureTableStorageApplicationLogsConfigResponse?>?
  azureTableStorage,

  /// Application logs to file system configuration.
  final pulumi.Input<FileSystemApplicationLogsConfigResponse?>? fileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBlobStorageApplicationLogsConfigResponse,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'azureTableStorage':
          ?pulumi.Input.mapOptionalInputValue<
            AzureTableStorageApplicationLogsConfigResponse,
            Map<String, dynamic>
          >(azureTableStorage, (value) => value.toMap()),
      'fileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            FileSystemApplicationLogsConfigResponse,
            Map<String, dynamic>
          >(fileSystem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        AzureBlobStorageApplicationLogsConfigResponse.fromMap,
      ),
      azureTableStorage: pulumi.decodeOptionalObjectInput(
        map['azureTableStorage'],
        AzureTableStorageApplicationLogsConfigResponse.fromMap,
      ),
      fileSystem: pulumi.decodeOptionalObjectInput(
        map['fileSystem'],
        FileSystemApplicationLogsConfigResponse.fromMap,
      ),
    );
  }
}
