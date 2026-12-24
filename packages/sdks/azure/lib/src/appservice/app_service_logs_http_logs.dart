// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_service_logs_http_logs_azure_blob_storage.dart';
import 'app_service_logs_http_logs_file_system.dart';

class const AppServiceLogsHttpLogs({
  /// An `azureBlobStorage` block as defined below.
  final pulumi.Input<AppServiceLogsHttpLogsAzureBlobStorage?>? azureBlobStorage,

  /// A `fileSystem` block as defined below.
  final pulumi.Input<AppServiceLogsHttpLogsFileSystem?>? fileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceLogsHttpLogsAzureBlobStorage,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'fileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceLogsHttpLogsFileSystem,
            Map<String, dynamic>
          >(fileSystem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        AppServiceLogsHttpLogsAzureBlobStorage.fromMap,
      ),
      fileSystem: pulumi.decodeOptionalObjectInput(
        map['fileSystem'],
        AppServiceLogsHttpLogsFileSystem.fromMap,
      ),
    );
  }
}
