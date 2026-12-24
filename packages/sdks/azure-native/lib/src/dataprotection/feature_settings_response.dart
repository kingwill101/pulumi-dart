// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_region_restore_settings_response.dart';
import 'cross_subscription_restore_settings_response.dart';

/// Class containing feature settings of vault
class const FeatureSettingsResponse({
  final pulumi.Input<CrossRegionRestoreSettingsResponse?>?
  crossRegionRestoreSettings,

  /// CrossSubscriptionRestore Settings
  final pulumi.Input<CrossSubscriptionRestoreSettingsResponse?>?
  crossSubscriptionRestoreSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossRegionRestoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CrossRegionRestoreSettingsResponse,
            Map<String, dynamic>
          >(crossRegionRestoreSettings, (value) => value.toMap()),
      'crossSubscriptionRestoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CrossSubscriptionRestoreSettingsResponse,
            Map<String, dynamic>
          >(crossSubscriptionRestoreSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossRegionRestoreSettings: pulumi.decodeOptionalObjectInput(
        map['crossRegionRestoreSettings'],
        CrossRegionRestoreSettingsResponse.fromMap,
      ),
      crossSubscriptionRestoreSettings: pulumi.decodeOptionalObjectInput(
        map['crossSubscriptionRestoreSettings'],
        CrossSubscriptionRestoreSettingsResponse.fromMap,
      ),
    );
  }
}
