// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_slot_logs_application_logs_azure_blob_storage.dart';

class const WindowsWebAppSlotLogsApplicationLogs({
  /// An `azureBlobStorage` block as defined below.
  final pulumi.Input<WindowsWebAppSlotLogsApplicationLogsAzureBlobStorage?>?
  azureBlobStorage,

  /// Log level. Possible values include: `Off`, `Verbose`, `Information`, `Warning`, and `Error`.
  required final pulumi.Input<String> fileSystemLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotLogsApplicationLogsAzureBlobStorage,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'fileSystemLevel': fileSystemLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        WindowsWebAppSlotLogsApplicationLogsAzureBlobStorage.fromMap,
      ),
      fileSystemLevel: pulumi.decodeInput(
        map['fileSystemLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
