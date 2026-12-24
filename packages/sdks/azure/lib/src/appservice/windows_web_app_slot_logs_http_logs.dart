// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_slot_logs_http_logs_azure_blob_storage.dart';
import 'windows_web_app_slot_logs_http_logs_file_system.dart';

class const WindowsWebAppSlotLogsHttpLogs({
  /// A `azureBlobStorageHttp` block as defined above.
  final pulumi.Input<WindowsWebAppSlotLogsHttpLogsAzureBlobStorage?>?
  azureBlobStorage,

  /// A `fileSystem` block as defined above.
  final pulumi.Input<WindowsWebAppSlotLogsHttpLogsFileSystem?>? fileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotLogsHttpLogsAzureBlobStorage,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'fileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotLogsHttpLogsFileSystem,
            Map<String, dynamic>
          >(fileSystem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        WindowsWebAppSlotLogsHttpLogsAzureBlobStorage.fromMap,
      ),
      fileSystem: pulumi.decodeOptionalObjectInput(
        map['fileSystem'],
        WindowsWebAppSlotLogsHttpLogsFileSystem.fromMap,
      ),
    );
  }
}
