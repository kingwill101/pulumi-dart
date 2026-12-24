// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_fabric_storage.dart';
import 'data_lake_local_storage.dart';
import 'data_lake_service_storage.dart';

/// Target storage for the DataLake. NOTE - Enum only storage is supported at a time.
class const DataLakeTargetStorage({
  /// DataLake service storage details.
  final pulumi.Input<DataLakeServiceStorage?>? datalakeStorage,

  /// Fabric one lake storage details.
  final pulumi.Input<DataLakeFabricStorage?>? fabricOneLake,

  /// Local storage details.
  final pulumi.Input<DataLakeLocalStorage?>? localStorage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datalakeStorage':
          ?pulumi.Input.mapOptionalInputValue<
            DataLakeServiceStorage,
            Map<String, dynamic>
          >(datalakeStorage, (value) => value.toMap()),
      'fabricOneLake':
          ?pulumi.Input.mapOptionalInputValue<
            DataLakeFabricStorage,
            Map<String, dynamic>
          >(fabricOneLake, (value) => value.toMap()),
      'localStorage':
          ?pulumi.Input.mapOptionalInputValue<
            DataLakeLocalStorage,
            Map<String, dynamic>
          >(localStorage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datalakeStorage: pulumi.decodeOptionalObjectInput(
        map['datalakeStorage'],
        DataLakeServiceStorage.fromMap,
      ),
      fabricOneLake: pulumi.decodeOptionalObjectInput(
        map['fabricOneLake'],
        DataLakeFabricStorage.fromMap,
      ),
      localStorage: pulumi.decodeOptionalObjectInput(
        map['localStorage'],
        DataLakeLocalStorage.fromMap,
      ),
    );
  }
}
