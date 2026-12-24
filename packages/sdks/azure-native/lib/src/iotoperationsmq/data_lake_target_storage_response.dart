// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_fabric_storage_response.dart';
import 'data_lake_local_storage_response.dart';
import 'data_lake_service_storage_response.dart';

/// Target storage for the DataLake. NOTE - Enum only storage is supported at a time.
class const DataLakeTargetStorageResponse({
  /// DataLake service storage details.
  final pulumi.Input<DataLakeServiceStorageResponse?>? datalakeStorage,

  /// Fabric one lake storage details.
  final pulumi.Input<DataLakeFabricStorageResponse?>? fabricOneLake,

  /// Local storage details.
  final pulumi.Input<DataLakeLocalStorageResponse?>? localStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datalakeStorage':
          ?pulumi.Input.mapOptionalInputValue<
            DataLakeServiceStorageResponse,
            Map<String, dynamic>
          >(datalakeStorage, (value) => value.toMap()),
      'fabricOneLake':
          ?pulumi.Input.mapOptionalInputValue<
            DataLakeFabricStorageResponse,
            Map<String, dynamic>
          >(fabricOneLake, (value) => value.toMap()),
      'localStorage':
          ?pulumi.Input.mapOptionalInputValue<
            DataLakeLocalStorageResponse,
            Map<String, dynamic>
          >(localStorage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datalakeStorage: pulumi.decodeOptionalObjectInput(
        map['datalakeStorage'],
        DataLakeServiceStorageResponse.fromMap,
      ),
      fabricOneLake: pulumi.decodeOptionalObjectInput(
        map['fabricOneLake'],
        DataLakeFabricStorageResponse.fromMap,
      ),
      localStorage: pulumi.decodeOptionalObjectInput(
        map['localStorage'],
        DataLakeLocalStorageResponse.fromMap,
      ),
    );
  }
}
