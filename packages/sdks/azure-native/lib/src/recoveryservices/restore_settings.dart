// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_subscription_restore_settings.dart';

/// Restore Settings  of the vault
class const RestoreSettings({
  /// Settings for CrossSubscriptionRestore
  final pulumi.Input<CrossSubscriptionRestoreSettings?>?
  crossSubscriptionRestoreSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossSubscriptionRestoreSettings':
          ?pulumi.Input.mapOptionalInputValue<
            CrossSubscriptionRestoreSettings,
            Map<String, dynamic>
          >(crossSubscriptionRestoreSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossSubscriptionRestoreSettings: pulumi.decodeOptionalObjectInput(
        map['crossSubscriptionRestoreSettings'],
        CrossSubscriptionRestoreSettings.fromMap,
      ),
    );
  }
}
