// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_log_application_log_azure_blob_storage.dart';

class const GetWindowsWebAppLogApplicationLog({
  /// A `azureBlobStorage` block as defined above.
  required final pulumi.Input<
    List<GetWindowsWebAppLogApplicationLogAzureBlobStorage>
  >
  azureBlobStorages,

  /// The logging level.
  required final pulumi.Input<String> fileSystemLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorages':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppLogApplicationLogAzureBlobStorage>,
            List<Map<String, dynamic>>
          >(
            azureBlobStorages,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppLogApplicationLogAzureBlobStorage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileSystemLevel': fileSystemLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorages: pulumi.decodeInput(
        map['azureBlobStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppLogApplicationLogAzureBlobStorage.fromMap,
        ),
      ),
      fileSystemLevel: pulumi.decodeInput(
        map['fileSystemLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
