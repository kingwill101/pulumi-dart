// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_fabric_storage_authentication.dart';
import 'fabric_guids.dart';
import 'fabric_names.dart';

/// DataLake Fabric Storage details.
class const DataLakeFabricStorage({
  /// DataLake fabric storage authentication details.
  required final pulumi.Input<DataLakeFabricStorageAuthentication>
  authentication,

  /// DataLake fabric storage endpoint to use.
  required final pulumi.Input<String> endpoint,

  /// Fabric path type to use.
  required final pulumi.Input<dynamic> fabricPath,

  /// Fabric one lake Guids.
  final pulumi.Input<FabricGuids?>? guids,

  /// Fabric one lake Names.
  final pulumi.Input<FabricNames?>? names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            DataLakeFabricStorageAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': endpoint,
      'fabricPath': fabricPath,
      'guids':
          ?pulumi.Input.mapOptionalInputValue<
            FabricGuids,
            Map<String, dynamic>
          >(guids, (value) => value.toMap()),
      'names':
          ?pulumi.Input.mapOptionalInputValue<
            FabricNames,
            Map<String, dynamic>
          >(names, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        DataLakeFabricStorageAuthentication.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      fabricPath: pulumi.decodeInput(map['fabricPath'], (value) => value),
      guids: pulumi.decodeOptionalObjectInput(
        map['guids'],
        FabricGuids.fromMap,
      ),
      names: pulumi.decodeOptionalObjectInput(
        map['names'],
        FabricNames.fromMap,
      ),
    );
  }
}
