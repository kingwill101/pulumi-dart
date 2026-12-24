// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_connector_credential_map.dart';
import 'installed_solution_map.dart';

/// Details of the Agriculture AgriDataManager.
class const AgriServiceResourceProperties({
  /// Data connector credentials of AgriService instance.
  final pulumi.Input<List<DataConnectorCredentialMap>?>?
  dataConnectorCredentials,

  /// AgriService installed solutions.
  final pulumi.Input<List<InstalledSolutionMap>?>? installedSolutions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataConnectorCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataConnectorCredentialMap>,
            List<Map<String, dynamic>>
          >(
            dataConnectorCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  DataConnectorCredentialMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'installedSolutions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstalledSolutionMap>,
            List<Map<String, dynamic>>
          >(
            installedSolutions,
            (value) =>
                pulumi.Input.encodeList<
                  InstalledSolutionMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataConnectorCredentials: pulumi.decodeOptionalInput(
        map['dataConnectorCredentials'],
        (value) =>
            pulumi.decodeObjectList(value, DataConnectorCredentialMap.fromMap),
      ),
      installedSolutions: pulumi.decodeOptionalInput(
        map['installedSolutions'],
        (value) => pulumi.decodeObjectList(value, InstalledSolutionMap.fromMap),
      ),
    );
  }
}
