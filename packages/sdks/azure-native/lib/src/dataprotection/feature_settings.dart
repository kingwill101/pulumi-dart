// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_region_restore_settings.dart';
import 'cross_subscription_restore_settings.dart';

/// Class containing feature settings of vault
class const FeatureSettings({
  final pulumi.Input<CrossRegionRestoreSettings?>? crossRegionRestoreSettings,

  /// CrossSubscriptionRestore Settings
  final pulumi.Input<CrossSubscriptionRestoreSettings?>?
  crossSubscriptionRestoreSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossRegionRestoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CrossRegionRestoreSettings,
            Map<String, dynamic>
          >(crossRegionRestoreSettings, (value) => value.toMap()),
      'crossSubscriptionRestoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CrossSubscriptionRestoreSettings,
            Map<String, dynamic>
          >(crossSubscriptionRestoreSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossRegionRestoreSettings: pulumi.decodeOptionalObjectInput(
        map['crossRegionRestoreSettings'],
        CrossRegionRestoreSettings.fromMap,
      ),
      crossSubscriptionRestoreSettings: pulumi.decodeOptionalObjectInput(
        map['crossSubscriptionRestoreSettings'],
        CrossSubscriptionRestoreSettings.fromMap,
      ),
    );
  }
}
