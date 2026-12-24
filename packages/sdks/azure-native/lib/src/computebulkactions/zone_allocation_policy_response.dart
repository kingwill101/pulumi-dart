// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_preference_response.dart';

/// ZoneAllocationPolicy for LaunchBulkInstancesOperation.
class const ZoneAllocationPolicyResponse({
  /// Distribution strategy used for zone allocation policy.
  required final pulumi.Input<String> distributionStrategy,

  /// Zone preferences, required when zone distribution strategy is Prioritized.
  final pulumi.Input<List<ZonePreferenceResponse>?>? zonePreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'distributionStrategy': distributionStrategy,
      'zonePreferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZonePreferenceResponse>,
            List<Map<String, dynamic>>
          >(
            zonePreferences,
            (value) =>
                pulumi.Input.encodeList<
                  ZonePreferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      distributionStrategy: pulumi.decodeInput(
        map['distributionStrategy'],
        pulumi.decodeString,
      ),
      zonePreferences: pulumi.decodeOptionalInput(
        map['zonePreferences'],
        (value) =>
            pulumi.decodeObjectList(value, ZonePreferenceResponse.fromMap),
      ),
    );
  }
}
