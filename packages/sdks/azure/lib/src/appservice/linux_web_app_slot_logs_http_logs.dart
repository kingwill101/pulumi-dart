// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_slot_logs_http_logs_azure_blob_storage.dart';
import 'linux_web_app_slot_logs_http_logs_file_system.dart';

class const LinuxWebAppSlotLogsHttpLogs({
  /// A `azureBlobStorageHttp` block as defined above.
  final pulumi.Input<LinuxWebAppSlotLogsHttpLogsAzureBlobStorage?>?
  azureBlobStorage,

  /// A `fileSystem` block as defined above.
  final pulumi.Input<LinuxWebAppSlotLogsHttpLogsFileSystem?>? fileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotLogsHttpLogsAzureBlobStorage,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'fileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotLogsHttpLogsFileSystem,
            Map<String, dynamic>
          >(fileSystem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        LinuxWebAppSlotLogsHttpLogsAzureBlobStorage.fromMap,
      ),
      fileSystem: pulumi.decodeOptionalObjectInput(
        map['fileSystem'],
        LinuxWebAppSlotLogsHttpLogsFileSystem.fromMap,
      ),
    );
  }
}
