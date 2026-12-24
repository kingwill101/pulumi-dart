// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agri_service_config_response.dart';
import 'data_connector_credential_map_response.dart';
import 'installed_solution_map_response.dart';
import 'managed_on_behalf_of_configuration_response.dart';

/// Details of the Agriculture AgriDataManager.
class const AgriServiceResourcePropertiesResponse({
  /// Config of the AgriService instance.
  final pulumi.Input<AgriServiceConfigResponse?>? config,

  /// Data connector credentials of AgriService instance.
  final pulumi.Input<List<DataConnectorCredentialMapResponse>?>?
  dataConnectorCredentials,

  /// AgriService installed solutions.
  final pulumi.Input<List<InstalledSolutionMapResponse>?>? installedSolutions,

  /// Managed On Behalf Of Configuration.
  required final pulumi.Input<ManagedOnBehalfOfConfigurationResponse>
  managedOnBehalfOfConfiguration,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            AgriServiceConfigResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'dataConnectorCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataConnectorCredentialMapResponse>,
            List<Map<String, dynamic>>
          >(
            dataConnectorCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  DataConnectorCredentialMapResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'installedSolutions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstalledSolutionMapResponse>,
            List<Map<String, dynamic>>
          >(
            installedSolutions,
            (value) =>
                pulumi.Input.encodeList<
                  InstalledSolutionMapResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedOnBehalfOfConfiguration':
          pulumi.Input.mapInputValue<
            ManagedOnBehalfOfConfigurationResponse,
            Map<String, dynamic>
          >(managedOnBehalfOfConfiguration, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        AgriServiceConfigResponse.fromMap,
      ),
      dataConnectorCredentials: pulumi.decodeOptionalInput(
        map['dataConnectorCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          DataConnectorCredentialMapResponse.fromMap,
        ),
      ),
      installedSolutions: pulumi.decodeOptionalInput(
        map['installedSolutions'],
        (value) => pulumi.decodeObjectList(
          value,
          InstalledSolutionMapResponse.fromMap,
        ),
      ),
      managedOnBehalfOfConfiguration: pulumi.decodeObjectInput(
        map['managedOnBehalfOfConfiguration'],
        ManagedOnBehalfOfConfigurationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
