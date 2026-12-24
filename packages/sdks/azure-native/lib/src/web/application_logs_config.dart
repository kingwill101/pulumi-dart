// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_storage_application_logs_config.dart';
import 'azure_table_storage_application_logs_config.dart';
import 'file_system_application_logs_config.dart';

/// Application logs configuration.
class const ApplicationLogsConfig({
  /// Application logs to blob storage configuration.
  final pulumi.Input<AzureBlobStorageApplicationLogsConfig?>? azureBlobStorage,

  /// Application logs to azure table storage configuration.
  final pulumi.Input<AzureTableStorageApplicationLogsConfig?>?
  azureTableStorage,

  /// Application logs to file system configuration.
  final pulumi.Input<FileSystemApplicationLogsConfig?>? fileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            AzureBlobStorageApplicationLogsConfig,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'azureTableStorage':
          ?pulumi.Input.mapOptionalInputValue<
            AzureTableStorageApplicationLogsConfig,
            Map<String, dynamic>
          >(azureTableStorage, (value) => value.toMap()),
      'fileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            FileSystemApplicationLogsConfig,
            Map<String, dynamic>
          >(fileSystem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        AzureBlobStorageApplicationLogsConfig.fromMap,
      ),
      azureTableStorage: pulumi.decodeOptionalObjectInput(
        map['azureTableStorage'],
        AzureTableStorageApplicationLogsConfig.fromMap,
      ),
      fileSystem: pulumi.decodeOptionalObjectInput(
        map['fileSystem'],
        FileSystemApplicationLogsConfig.fromMap,
      ),
    );
  }
}
