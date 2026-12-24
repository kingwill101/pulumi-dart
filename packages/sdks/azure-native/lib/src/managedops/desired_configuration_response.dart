// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_configuration_response.dart';
import 'change_tracking_configuration_response.dart';

/// Desired configuration input by the user.
class const DesiredConfigurationResponse({
  /// Configuration for the Azure Monitor Insights service.
  required final pulumi.Input<AzureMonitorConfigurationResponse>
  azureMonitorInsights,

  /// Configuration for the Change Tracking and Inventory service.
  required final pulumi.Input<ChangeTrackingConfigurationResponse>
  changeTrackingAndInventory,

  /// Desired enablement state of the Defender Cloud Security Posture Management (CSPM) service.
  final pulumi.Input<String?>? defenderCspm,

  /// Desired enablement state of the Defender For Servers service.
  final pulumi.Input<String?>? defenderForServers,

  /// User assigned Managed Identity used to perform operations on machines managed by Ops360.
  required final pulumi.Input<String> userAssignedManagedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorInsights':
          pulumi.Input.mapInputValue<
            AzureMonitorConfigurationResponse,
            Map<String, dynamic>
          >(azureMonitorInsights, (value) => value.toMap()),
      'changeTrackingAndInventory':
          pulumi.Input.mapInputValue<
            ChangeTrackingConfigurationResponse,
            Map<String, dynamic>
          >(changeTrackingAndInventory, (value) => value.toMap()),
      'defenderCspm': ?defenderCspm,
      'defenderForServers': ?defenderForServers,
      'userAssignedManagedIdentityId': userAssignedManagedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorInsights: pulumi.decodeObjectInput(
        map['azureMonitorInsights'],
        AzureMonitorConfigurationResponse.fromMap,
      ),
      changeTrackingAndInventory: pulumi.decodeObjectInput(
        map['changeTrackingAndInventory'],
        ChangeTrackingConfigurationResponse.fromMap,
      ),
      defenderCspm: pulumi.decodeOptionalInput(
        map['defenderCspm'],
        pulumi.decodeString,
      ),
      defenderForServers: pulumi.decodeOptionalInput(
        map['defenderForServers'],
        pulumi.decodeString,
      ),
      userAssignedManagedIdentityId: pulumi.decodeInput(
        map['userAssignedManagedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
