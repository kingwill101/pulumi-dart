// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_web_app_log_http_log_azure_blob_storage.dart';
import 'get_linux_web_app_log_http_log_file_system.dart';

class const GetLinuxWebAppLogHttpLog({
  /// A `azureBlobStorage` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppLogHttpLogAzureBlobStorage>>
  azureBlobStorages,

  /// A `fileSystem` block as defined above.
  required final pulumi.Input<List<GetLinuxWebAppLogHttpLogFileSystem>>
  fileSystems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureBlobStorages':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppLogHttpLogAzureBlobStorage>,
            List<Map<String, dynamic>>
          >(
            azureBlobStorages,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppLogHttpLogAzureBlobStorage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileSystems':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppLogHttpLogFileSystem>,
            List<Map<String, dynamic>>
          >(
            fileSystems,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppLogHttpLogFileSystem,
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
          GetLinuxWebAppLogHttpLogAzureBlobStorage.fromMap,
        ),
      ),
      fileSystems: pulumi.decodeInput(
        map['fileSystems'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppLogHttpLogFileSystem.fromMap,
        ),
      ),
    );
  }
}
