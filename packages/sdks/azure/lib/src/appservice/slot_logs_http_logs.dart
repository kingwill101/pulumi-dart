// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slot_logs_http_logs_azure_blob_storage.dart';
import 'slot_logs_http_logs_file_system.dart';

class const SlotLogsHttpLogs({
  /// An `azureBlobStorage` block as defined below.
  final pulumi.Input<SlotLogsHttpLogsAzureBlobStorage?>? azureBlobStorage,

  /// A `fileSystem` block as defined below.
  final pulumi.Input<SlotLogsHttpLogsFileSystem?>? fileSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            SlotLogsHttpLogsAzureBlobStorage,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'fileSystem':
          ?pulumi.Input.mapOptionalInputValue<
            SlotLogsHttpLogsFileSystem,
            Map<String, dynamic>
          >(fileSystem, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        SlotLogsHttpLogsAzureBlobStorage.fromMap,
      ),
      fileSystem: pulumi.decodeOptionalObjectInput(
        map['fileSystem'],
        SlotLogsHttpLogsFileSystem.fromMap,
      ),
    );
  }
}
