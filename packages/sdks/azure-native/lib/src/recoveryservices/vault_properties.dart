// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitoring_settings.dart';
import 'restore_settings.dart';
import 'security_settings.dart';
import 'vault_properties_encryption.dart';
import 'vault_properties_redundancy_settings.dart';

/// Properties of the vault.
class const VaultProperties({
  /// Customer Managed Key details of the resource.
  final pulumi.Input<VaultPropertiesEncryption?>? encryption,

  /// Monitoring Settings of the vault
  final pulumi.Input<MonitoringSettings?>? monitoringSettings,

  /// property to enable or disable resource provider inbound network traffic from public clients
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The redundancy Settings of a Vault
  final pulumi.Input<VaultPropertiesRedundancySettings?>? redundancySettings,

  /// ResourceGuardOperationRequests on which LAC check will be performed
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Restore Settings of the vault
  final pulumi.Input<RestoreSettings?>? restoreSettings,

  /// Security Settings of the vault
  final pulumi.Input<SecuritySettings?>? securitySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            VaultPropertiesEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'monitoringSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringSettings,
            Map<String, dynamic>
          >(monitoringSettings, (value) => value.toMap()),
      'publicNetworkAccess': ?publicNetworkAccess,
      'redundancySettings':
          ?pulumi.Input.mapOptionalInputValue<
            VaultPropertiesRedundancySettings,
            Map<String, dynamic>
          >(redundancySettings, (value) => value.toMap()),
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'restoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreSettings,
            Map<String, dynamic>
          >(restoreSettings, (value) => value.toMap()),
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            SecuritySettings,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        VaultPropertiesEncryption.fromMap,
      ),
      monitoringSettings: pulumi.decodeOptionalObjectInput(
        map['monitoringSettings'],
        MonitoringSettings.fromMap,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      redundancySettings: pulumi.decodeOptionalObjectInput(
        map['redundancySettings'],
        VaultPropertiesRedundancySettings.fromMap,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      restoreSettings: pulumi.decodeOptionalObjectInput(
        map['restoreSettings'],
        RestoreSettings.fromMap,
      ),
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        SecuritySettings.fromMap,
      ),
    );
  }
}
