// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_lake_fabric_storage_authentication_response.dart';
import 'fabric_guids_response.dart';
import 'fabric_names_response.dart';

/// DataLake Fabric Storage details.
class const DataLakeFabricStorageResponse({
  /// DataLake fabric storage authentication details.
  required final pulumi.Input<DataLakeFabricStorageAuthenticationResponse>
  authentication,

  /// DataLake fabric storage endpoint to use.
  required final pulumi.Input<String> endpoint,

  /// Fabric path type to use.
  required final pulumi.Input<String> fabricPath,

  /// Fabric one lake Guids.
  final pulumi.Input<FabricGuidsResponse?>? guids,

  /// Fabric one lake Names.
  final pulumi.Input<FabricNamesResponse?>? names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            DataLakeFabricStorageAuthenticationResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': endpoint,
      'fabricPath': fabricPath,
      'guids':
          ?pulumi.Input.mapOptionalInputValue<
            FabricGuidsResponse,
            Map<String, dynamic>
          >(guids, (value) => value.toMap()),
      'names':
          ?pulumi.Input.mapOptionalInputValue<
            FabricNamesResponse,
            Map<String, dynamic>
          >(names, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        DataLakeFabricStorageAuthenticationResponse.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      fabricPath: pulumi.decodeInput(map['fabricPath'], pulumi.decodeString),
      guids: pulumi.decodeOptionalObjectInput(
        map['guids'],
        FabricGuidsResponse.fromMap,
      ),
      names: pulumi.decodeOptionalObjectInput(
        map['names'],
        FabricNamesResponse.fromMap,
      ),
    );
  }
}
