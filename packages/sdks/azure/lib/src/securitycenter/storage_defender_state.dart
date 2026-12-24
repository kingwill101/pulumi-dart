// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StorageDefender resources.
class const StorageDefenderState({
  /// The max GB to be scanned per Month. Must be `-1` or above `0`. Omit this property or set to `-1` if no capping is needed. Defaults to `-1`.
  final pulumi.Input<int?>? malwareScanningOnUploadCapGbPerMonth,

  /// Whether On Upload malware scanning should be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? malwareScanningOnUploadEnabled,

  /// Whether the settings defined for this storage account should override the settings defined for the subscription. Defaults to `false`.
  final pulumi.Input<bool?>? overrideSubscriptionSettingsEnabled,

  /// The Event Grid Topic where every scan result will be sent to. When you set an Event Grid custom topic, you must set `overrideSubscriptionSettingsEnabled` to `true` to override the subscription-level settings.
  final pulumi.Input<String?>? scanResultsEventGridTopicId,

  /// Whether Sensitive Data Discovery should be enabled. Defaults to `false`.
  final pulumi.Input<bool?>? sensitiveDataDiscoveryEnabled,

  /// The ID of the storage account the defender applied to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'malwareScanningOnUploadCapGbPerMonth':
          ?malwareScanningOnUploadCapGbPerMonth,
      'malwareScanningOnUploadEnabled': ?malwareScanningOnUploadEnabled,
      'overrideSubscriptionSettingsEnabled':
          ?overrideSubscriptionSettingsEnabled,
      'scanResultsEventGridTopicId': ?scanResultsEventGridTopicId,
      'sensitiveDataDiscoveryEnabled': ?sensitiveDataDiscoveryEnabled,
      'storageAccountId': ?storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      malwareScanningOnUploadCapGbPerMonth: pulumi.decodeOptionalInput(
        map['malwareScanningOnUploadCapGbPerMonth'],
        pulumi.decodeInt,
      ),
      malwareScanningOnUploadEnabled: pulumi.decodeOptionalInput(
        map['malwareScanningOnUploadEnabled'],
        pulumi.decodeBool,
      ),
      overrideSubscriptionSettingsEnabled: pulumi.decodeOptionalInput(
        map['overrideSubscriptionSettingsEnabled'],
        pulumi.decodeBool,
      ),
      scanResultsEventGridTopicId: pulumi.decodeOptionalInput(
        map['scanResultsEventGridTopicId'],
        pulumi.decodeString,
      ),
      sensitiveDataDiscoveryEnabled: pulumi.decodeOptionalInput(
        map['sensitiveDataDiscoveryEnabled'],
        pulumi.decodeBool,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
