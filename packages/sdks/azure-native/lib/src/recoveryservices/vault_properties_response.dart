// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_settings_response.dart';
import 'private_endpoint_connection_vault_properties_response.dart';
import 'restore_settings_response.dart';
import 'security_settings_response.dart';
import 'upgrade_details_response.dart';
import 'vault_properties_response_encryption.dart';
import 'vault_properties_response_move_details.dart';
import 'vault_properties_response_redundancy_settings.dart';

/// Properties of the vault.
class const VaultPropertiesResponse({
  /// Backup storage version
  required final pulumi.Input<String> backupStorageVersion,

  /// Security levels of Recovery Services Vault for business continuity and disaster recovery
  required final pulumi.Input<String> bcdrSecurityLevel,

  /// Customer Managed Key details of the resource.
  final pulumi.Input<VaultPropertiesResponseEncryption?>? encryption,

  /// Monitoring Settings of the vault
  final pulumi.Input<MonitoringSettingsResponse?>? monitoringSettings,

  /// The details of the latest move operation performed on the Azure Resource
  final pulumi.Input<VaultPropertiesResponseMoveDetails?>? moveDetails,

  /// The State of the Resource after the move operation
  required final pulumi.Input<String> moveState,

  /// List of private endpoint connection.
  required final pulumi.Input<
    List<PrivateEndpointConnectionVaultPropertiesResponse>
  >
  privateEndpointConnections,

  /// Private endpoint state for backup.
  required final pulumi.Input<String> privateEndpointStateForBackup,

  /// Private endpoint state for site recovery.
  required final pulumi.Input<String> privateEndpointStateForSiteRecovery,

  /// Provisioning State.
  required final pulumi.Input<String> provisioningState,

  /// property to enable or disable resource provider inbound network traffic from public clients
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The redundancy Settings of a Vault
  final pulumi.Input<VaultPropertiesResponseRedundancySettings?>?
  redundancySettings,

  /// ResourceGuardOperationRequests on which LAC check will be performed
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Restore Settings of the vault
  final pulumi.Input<RestoreSettingsResponse?>? restoreSettings,

  /// Secure Score of Recovery Services Vault
  required final pulumi.Input<String> secureScore,

  /// Security Settings of the vault
  final pulumi.Input<SecuritySettingsResponse?>? securitySettings,

  /// Details for upgrading vault.
  final pulumi.Input<UpgradeDetailsResponse?>? upgradeDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupStorageVersion': backupStorageVersion,
      'bcdrSecurityLevel': bcdrSecurityLevel,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            VaultPropertiesResponseEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'monitoringSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringSettingsResponse,
            Map<String, dynamic>
          >(monitoringSettings, (value) => value.toMap()),
      'moveDetails':
          ?pulumi.Input.mapOptionalInputValue<
            VaultPropertiesResponseMoveDetails,
            Map<String, dynamic>
          >(moveDetails, (value) => value.toMap()),
      'moveState': moveState,
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionVaultPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionVaultPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateEndpointStateForBackup': privateEndpointStateForBackup,
      'privateEndpointStateForSiteRecovery':
          privateEndpointStateForSiteRecovery,
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'redundancySettings':
          ?pulumi.Input.mapOptionalInputValue<
            VaultPropertiesResponseRedundancySettings,
            Map<String, dynamic>
          >(redundancySettings, (value) => value.toMap()),
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'restoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreSettingsResponse,
            Map<String, dynamic>
          >(restoreSettings, (value) => value.toMap()),
      'secureScore': secureScore,
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            SecuritySettingsResponse,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'upgradeDetails':
          ?pulumi.Input.mapOptionalInputValue<
            UpgradeDetailsResponse,
            Map<String, dynamic>
          >(upgradeDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupStorageVersion: pulumi.decodeInput(
        map['backupStorageVersion'],
        pulumi.decodeString,
      ),
      bcdrSecurityLevel: pulumi.decodeInput(
        map['bcdrSecurityLevel'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        VaultPropertiesResponseEncryption.fromMap,
      ),
      monitoringSettings: pulumi.decodeOptionalObjectInput(
        map['monitoringSettings'],
        MonitoringSettingsResponse.fromMap,
      ),
      moveDetails: pulumi.decodeOptionalObjectInput(
        map['moveDetails'],
        VaultPropertiesResponseMoveDetails.fromMap,
      ),
      moveState: pulumi.decodeInput(map['moveState'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionVaultPropertiesResponse.fromMap,
        ),
      ),
      privateEndpointStateForBackup: pulumi.decodeInput(
        map['privateEndpointStateForBackup'],
        pulumi.decodeString,
      ),
      privateEndpointStateForSiteRecovery: pulumi.decodeInput(
        map['privateEndpointStateForSiteRecovery'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      redundancySettings: pulumi.decodeOptionalObjectInput(
        map['redundancySettings'],
        VaultPropertiesResponseRedundancySettings.fromMap,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      restoreSettings: pulumi.decodeOptionalObjectInput(
        map['restoreSettings'],
        RestoreSettingsResponse.fromMap,
      ),
      secureScore: pulumi.decodeInput(map['secureScore'], pulumi.decodeString),
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        SecuritySettingsResponse.fromMap,
      ),
      upgradeDetails: pulumi.decodeOptionalObjectInput(
        map['upgradeDetails'],
        UpgradeDetailsResponse.fromMap,
      ),
    );
  }
}
