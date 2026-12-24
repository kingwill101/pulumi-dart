// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_preference.dart';

/// ZoneAllocationPolicy for LaunchBulkInstancesOperation.
class const ZoneAllocationPolicy({
  /// Distribution strategy used for zone allocation policy.
  required final pulumi.Input<dynamic> distributionStrategy,

  /// Zone preferences, required when zone distribution strategy is Prioritized.
  final pulumi.Input<List<ZonePreference>?>? zonePreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionStrategy': distributionStrategy,
      'zonePreferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZonePreference>,
            List<Map<String, dynamic>>
          >(
            zonePreferences,
            (value) =>
                pulumi.Input.encodeList<ZonePreference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionStrategy: pulumi.decodeInput(
        map['distributionStrategy'],
        (value) => value,
      ),
      zonePreferences: pulumi.decodeOptionalInput(
        map['zonePreferences'],
        (value) => pulumi.decodeObjectList(value, ZonePreference.fromMap),
      ),
    );
  }
}
