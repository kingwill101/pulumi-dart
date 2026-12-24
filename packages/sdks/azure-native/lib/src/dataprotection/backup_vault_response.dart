// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_settings_response.dart';
import 'monitoring_settings_response.dart';
import 'resource_move_details_response.dart';
import 'security_settings_response.dart';
import 'storage_setting_response.dart';

/// Backup Vault
class const BackupVaultResponse({
  /// Security Level of Backup Vault
  required final pulumi.Input<String> bcdrSecurityLevel,

  /// Feature Settings
  final pulumi.Input<FeatureSettingsResponse?>? featureSettings,

  /// Is vault protected by resource guard
  required final pulumi.Input<bool> isVaultProtectedByResourceGuard,

  /// Monitoring Settings
  final pulumi.Input<MonitoringSettingsResponse?>? monitoringSettings,

  /// Provisioning state of the BackupVault resource
  required final pulumi.Input<String> provisioningState,

  /// List of replicated regions for Backup Vault
  final pulumi.Input<List<String>?>? replicatedRegions,

  /// ResourceGuardOperationRequests on which LAC check will be performed
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Resource move details for backup vault
  required final pulumi.Input<ResourceMoveDetailsResponse> resourceMoveDetails,

  /// Resource move state for backup vault
  required final pulumi.Input<String> resourceMoveState,

  /// Secure Score of Backup Vault
  required final pulumi.Input<String> secureScore,

  /// Security Settings
  final pulumi.Input<SecuritySettingsResponse?>? securitySettings,

  /// Storage Settings
  required final pulumi.Input<List<StorageSettingResponse>> storageSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bcdrSecurityLevel': bcdrSecurityLevel,
      'featureSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSettingsResponse,
            Map<String, dynamic>
          >(featureSettings, (value) => value.toMap()),
      'isVaultProtectedByResourceGuard': isVaultProtectedByResourceGuard,
      'monitoringSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringSettingsResponse,
            Map<String, dynamic>
          >(monitoringSettings, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'replicatedRegions': ?replicatedRegions,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'resourceMoveDetails':
          pulumi.Input.mapInputValue<
            ResourceMoveDetailsResponse,
            Map<String, dynamic>
          >(resourceMoveDetails, (value) => value.toMap()),
      'resourceMoveState': resourceMoveState,
      'secureScore': secureScore,
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            SecuritySettingsResponse,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'storageSettings':
          pulumi.Input.mapInputValue<
            List<StorageSettingResponse>,
            List<Map<String, dynamic>>
          >(
            storageSettings,
            (value) =>
                pulumi.Input.encodeList<
                  StorageSettingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bcdrSecurityLevel: pulumi.decodeInput(
        map['bcdrSecurityLevel'],
        pulumi.decodeString,
      ),
      featureSettings: pulumi.decodeOptionalObjectInput(
        map['featureSettings'],
        FeatureSettingsResponse.fromMap,
      ),
      isVaultProtectedByResourceGuard: pulumi.decodeInput(
        map['isVaultProtectedByResourceGuard'],
        pulumi.decodeBool,
      ),
      monitoringSettings: pulumi.decodeOptionalObjectInput(
        map['monitoringSettings'],
        MonitoringSettingsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      replicatedRegions: pulumi.decodeOptionalInput(
        map['replicatedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceMoveDetails: pulumi.decodeObjectInput(
        map['resourceMoveDetails'],
        ResourceMoveDetailsResponse.fromMap,
      ),
      resourceMoveState: pulumi.decodeInput(
        map['resourceMoveState'],
        pulumi.decodeString,
      ),
      secureScore: pulumi.decodeInput(map['secureScore'], pulumi.decodeString),
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        SecuritySettingsResponse.fromMap,
      ),
      storageSettings: pulumi.decodeInput(
        map['storageSettings'],
        (value) =>
            pulumi.decodeObjectList(value, StorageSettingResponse.fromMap),
      ),
    );
  }
}
