// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_service_logs_application_logs_azure_blob_storage.dart';

class const AppServiceLogsApplicationLogs({
  /// An `azureBlobStorage` block as defined below.
  final pulumi.Input<AppServiceLogsApplicationLogsAzureBlobStorage?>?
  azureBlobStorage,

  /// Log level for filesystem based logging. Supported values are `Error`, `Information`, `Verbose`, `Warning` and `Off`. Defaults to `Off`.
  final pulumi.Input<String?>? fileSystemLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorage':
          ?pulumi.Input.mapOptionalInputValue<
            AppServiceLogsApplicationLogsAzureBlobStorage,
            Map<String, dynamic>
          >(azureBlobStorage, (value) => value.toMap()),
      'fileSystemLevel': ?fileSystemLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorage: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorage'],
        AppServiceLogsApplicationLogsAzureBlobStorage.fromMap,
      ),
      fileSystemLevel: pulumi.decodeOptionalInput(
        map['fileSystemLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
