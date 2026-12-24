// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'slot_logs_application_logs_azure_blob_storage.dart';

class const SlotLogsApplicationLogs({
  /// An `azureBlobStorage` block as defined below.
  final pulumi.Input<SlotLogsApplicationLogsAzureBlobStorage?>?
  azureBlobStorage,

  /// The file system log level. Possible values are `Off`, `Error`, `Warning`, `Information`, and `Verbose`. Defaults to `Off`.
  final pulumi.Input<String?>? fileSystemLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            SlotLogsApplicationLogsAzureBlobStorage,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'fileSystemLevel': ?fileSystemLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        SlotLogsApplicationLogsAzureBlobStorage.fromMap,
      ),
      fileSystemLevel: pulumi.decodeOptionalInput(
        map['fileSystemLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
