// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_service_storage_authentication.dart';

/// DataLake Service Storage details.
class const DataLakeServiceStorage({
  /// DataLake service storage authentication details. NOTE - Enum only one method is supported.
  required final pulumi.Input<DataLakeServiceStorageAuthentication>
  authentication,

  /// DataLake service storage endpoint to use.
  required final pulumi.Input<String> endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            DataLakeServiceStorageAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': endpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        DataLakeServiceStorageAuthentication.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
    );
  }
}
