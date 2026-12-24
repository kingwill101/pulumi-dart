// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_logs_http_logs_azure_blob_storage.dart';
import 'linux_web_app_logs_http_logs_file_system.dart';

class const LinuxWebAppLogsHttpLogs({
  /// A `azureBlobStorageHttp` block as defined above.
  final pulumi.Input<LinuxWebAppLogsHttpLogsAzureBlobStorage?>?
  azureBlobStorage,

  /// A `fileSystem` block as defined above.
  final pulumi.Input<LinuxWebAppLogsHttpLogsFileSystem?>? fileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppLogsHttpLogsAzureBlobStorage,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'fileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppLogsHttpLogsFileSystem,
            Map<String, dynamic>
          >(fileSystem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        LinuxWebAppLogsHttpLogsAzureBlobStorage.fromMap,
      ),
      fileSystem: pulumi.decodeOptionalObjectInput(
        map['fileSystem'],
        LinuxWebAppLogsHttpLogsFileSystem.fromMap,
      ),
    );
  }
}
