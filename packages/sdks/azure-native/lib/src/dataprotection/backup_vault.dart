// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_settings.dart';
import 'monitoring_settings.dart';
import 'security_settings.dart';
import 'storage_setting.dart';

/// Backup Vault
class const BackupVault({
  /// Feature Settings
  final pulumi.Input<FeatureSettings?>? featureSettings,

  /// Monitoring Settings
  final pulumi.Input<MonitoringSettings?>? monitoringSettings,

  /// List of replicated regions for Backup Vault
  final pulumi.Input<List<String>?>? replicatedRegions,

  /// ResourceGuardOperationRequests on which LAC check will be performed
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Security Settings
  final pulumi.Input<SecuritySettings?>? securitySettings,

  /// Storage Settings
  required final pulumi.Input<List<StorageSetting>> storageSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSettings,
            Map<String, dynamic>
          >(featureSettings, (value) => value.toMap()),
      'monitoringSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringSettings,
            Map<String, dynamic>
          >(monitoringSettings, (value) => value.toMap()),
      'replicatedRegions': ?replicatedRegions,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            SecuritySettings,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
      'storageSettings':
          pulumi.Input.mapInputValue<
            List<StorageSetting>,
            List<Map<String, dynamic>>
          >(
            storageSettings,
            (value) =>
                pulumi.Input.encodeList<StorageSetting, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureSettings: pulumi.decodeOptionalObjectInput(
        map['featureSettings'],
        FeatureSettings.fromMap,
      ),
      monitoringSettings: pulumi.decodeOptionalObjectInput(
        map['monitoringSettings'],
        MonitoringSettings.fromMap,
      ),
      replicatedRegions: pulumi.decodeOptionalInput(
        map['replicatedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        SecuritySettings.fromMap,
      ),
      storageSettings: pulumi.decodeInput(
        map['storageSettings'],
        (value) => pulumi.decodeObjectList(value, StorageSetting.fromMap),
      ),
    );
  }
}
