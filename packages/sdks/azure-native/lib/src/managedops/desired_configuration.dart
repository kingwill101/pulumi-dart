// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_configuration.dart';
import 'change_tracking_configuration.dart';

/// Desired configuration input by the user.
class const DesiredConfiguration({
  /// Configuration for the Azure Monitor Insights service.
  required final pulumi.Input<AzureMonitorConfiguration> azureMonitorInsights,

  /// Configuration for the Change Tracking and Inventory service.
  required final pulumi.Input<ChangeTrackingConfiguration>
  changeTrackingAndInventory,

  /// Desired enablement state of the Defender Cloud Security Posture Management (CSPM) service.
  final pulumi.Input<dynamic>? defenderCspm,

  /// Desired enablement state of the Defender For Servers service.
  final pulumi.Input<dynamic>? defenderForServers,

  /// User assigned Managed Identity used to perform operations on machines managed by Ops360.
  required final pulumi.Input<String> userAssignedManagedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorInsights':
          pulumi.Input.mapInputValue<
            AzureMonitorConfiguration,
            Map<String, dynamic>
          >(azureMonitorInsights, (value) => value.toMap()),
      'changeTrackingAndInventory':
          pulumi.Input.mapInputValue<
            ChangeTrackingConfiguration,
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
        AzureMonitorConfiguration.fromMap,
      ),
      changeTrackingAndInventory: pulumi.decodeObjectInput(
        map['changeTrackingAndInventory'],
        ChangeTrackingConfiguration.fromMap,
      ),
      defenderCspm: pulumi.decodeOptionalInput(
        map['defenderCspm'],
        (value) => value,
      ),
      defenderForServers: pulumi.decodeOptionalInput(
        map['defenderForServers'],
        (value) => value,
      ),
      userAssignedManagedIdentityId: pulumi.decodeInput(
        map['userAssignedManagedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
