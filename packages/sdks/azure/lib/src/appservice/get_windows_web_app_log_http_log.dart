// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_log_http_log_azure_blob_storage.dart';
import 'get_windows_web_app_log_http_log_file_system.dart';

class const GetWindowsWebAppLogHttpLog({
  /// A `azureBlobStorage` block as defined above.
  required final pulumi.Input<List<GetWindowsWebAppLogHttpLogAzureBlobStorage>>
  azureBlobStorages,

  /// A `fileSystem` block as defined above.
  required final pulumi.Input<List<GetWindowsWebAppLogHttpLogFileSystem>>
  fileSystems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorages':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppLogHttpLogAzureBlobStorage>,
            List<Map<String, dynamic>>
          >(
            azureBlobStorages,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppLogHttpLogAzureBlobStorage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileSystems':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppLogHttpLogFileSystem>,
            List<Map<String, dynamic>>
          >(
            fileSystems,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppLogHttpLogFileSystem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureBlobStorages: pulumi.decodeInput(
        map['azureBlobStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppLogHttpLogAzureBlobStorage.fromMap,
        ),
      ),
      fileSystems: pulumi.decodeInput(
        map['fileSystems'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppLogHttpLogFileSystem.fromMap,
        ),
      ),
    );
  }
}
