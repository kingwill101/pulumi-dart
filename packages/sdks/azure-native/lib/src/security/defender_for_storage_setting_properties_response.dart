// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'malware_scanning_properties_response.dart';
import 'sensitive_data_discovery_properties_response.dart';

/// Defender for Storage resource properties.
class const DefenderForStorageSettingPropertiesResponse({
  /// Indicates whether Defender for Storage is enabled on this storage account.
  final pulumi.Input<bool?>? isEnabled,

  /// Properties of Malware Scanning.
  final pulumi.Input<MalwareScanningPropertiesResponse?>? malwareScanning,

  /// Indicates whether the settings defined for this storage account should override the settings defined for the subscription.
  final pulumi.Input<bool?>? overrideSubscriptionLevelSettings,

  /// Properties of Sensitive Data Discovery.
  final pulumi.Input<SensitiveDataDiscoveryPropertiesResponse?>?
  sensitiveDataDiscovery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isEnabled': ?isEnabled,
      'malwareScanning':
          ?pulumi.Input.mapOptionalInputValue<
            MalwareScanningPropertiesResponse,
            Map<String, dynamic>
          >(malwareScanning, (value) => value.toMap()),
      'overrideSubscriptionLevelSettings': ?overrideSubscriptionLevelSettings,
      'sensitiveDataDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            SensitiveDataDiscoveryPropertiesResponse,
            Map<String, dynamic>
          >(sensitiveDataDiscovery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      malwareScanning: pulumi.decodeOptionalObjectInput(
        map['malwareScanning'],
        MalwareScanningPropertiesResponse.fromMap,
      ),
      overrideSubscriptionLevelSettings: pulumi.decodeOptionalInput(
        map['overrideSubscriptionLevelSettings'],
        pulumi.decodeBool,
      ),
      sensitiveDataDiscovery: pulumi.decodeOptionalObjectInput(
        map['sensitiveDataDiscovery'],
        SensitiveDataDiscoveryPropertiesResponse.fromMap,
      ),
    );
  }
}
