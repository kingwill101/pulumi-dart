// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_information_response.dart';
import 'change_tracking_information_response.dart';
import 'defender_cspm_information_response.dart';
import 'defender_for_servers_information_response.dart';
import 'guest_configuration_information_response.dart';
import 'update_manager_information_response.dart';

/// Services provisioned by this resource.
class const ServiceInformationResponse({
  /// Azure Monitor Insights service information.
  required final pulumi.Input<AzureMonitorInformationResponse>
  azureMonitorInsights,

  /// Azure Policy and Machine Configuration service information.
  required final pulumi.Input<GuestConfigurationInformationResponse>
  azurePolicyAndMachineConfiguration,

  /// Azure Update Manager service information.
  required final pulumi.Input<UpdateManagerInformationResponse>
  azureUpdateManager,

  /// Change Tracking and Inventory service information.
  required final pulumi.Input<ChangeTrackingInformationResponse>
  changeTrackingAndInventory,

  /// Defender for Cloud's Cloud security posture management (CSPM) service information.
  required final pulumi.Input<DefenderCspmInformationResponse> defenderCspm,

  /// Defender for Servers service information.
  required final pulumi.Input<DefenderForServersInformationResponse>
  defenderForServers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorInsights':
          pulumi.Input.mapInputValue<
            AzureMonitorInformationResponse,
            Map<String, dynamic>
          >(azureMonitorInsights, (value) => value.toMap()),
      'azurePolicyAndMachineConfiguration':
          pulumi.Input.mapInputValue<
            GuestConfigurationInformationResponse,
            Map<String, dynamic>
          >(azurePolicyAndMachineConfiguration, (value) => value.toMap()),
      'azureUpdateManager':
          pulumi.Input.mapInputValue<
            UpdateManagerInformationResponse,
            Map<String, dynamic>
          >(azureUpdateManager, (value) => value.toMap()),
      'changeTrackingAndInventory':
          pulumi.Input.mapInputValue<
            ChangeTrackingInformationResponse,
            Map<String, dynamic>
          >(changeTrackingAndInventory, (value) => value.toMap()),
      'defenderCspm':
          pulumi.Input.mapInputValue<
            DefenderCspmInformationResponse,
            Map<String, dynamic>
          >(defenderCspm, (value) => value.toMap()),
      'defenderForServers':
          pulumi.Input.mapInputValue<
            DefenderForServersInformationResponse,
            Map<String, dynamic>
          >(defenderForServers, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorInsights: pulumi.decodeObjectInput(
        map['azureMonitorInsights'],
        AzureMonitorInformationResponse.fromMap,
      ),
      azurePolicyAndMachineConfiguration: pulumi.decodeObjectInput(
        map['azurePolicyAndMachineConfiguration'],
        GuestConfigurationInformationResponse.fromMap,
      ),
      azureUpdateManager: pulumi.decodeObjectInput(
        map['azureUpdateManager'],
        UpdateManagerInformationResponse.fromMap,
      ),
      changeTrackingAndInventory: pulumi.decodeObjectInput(
        map['changeTrackingAndInventory'],
        ChangeTrackingInformationResponse.fromMap,
      ),
      defenderCspm: pulumi.decodeObjectInput(
        map['defenderCspm'],
        DefenderCspmInformationResponse.fromMap,
      ),
      defenderForServers: pulumi.decodeObjectInput(
        map['defenderForServers'],
        DefenderForServersInformationResponse.fromMap,
      ),
    );
  }
}
