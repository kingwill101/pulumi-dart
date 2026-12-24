// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeReplicationDestinationVolumeParametersTieringPolicy({
  /// Optional. Time in days to mark the volume's data block as cold and make it eligible for tiering, can be range from 2-183.
  /// Default is 31.
  final pulumi.Input<int?>? coolingThresholdDays,

  /// Flag indicating that the hot tier bypass mode is enabled. Default is false.
  /// Only applicable to Flex service level.
  final pulumi.Input<bool?>? hotTierBypassModeEnabled,

  /// Optional. Flag indicating if the volume has tiering policy enable/pause. Default is PAUSED.
  /// Default value is `PAUSED`.
  /// Possible values are: `ENABLED`, `PAUSED`.
  final pulumi.Input<String?>? tierAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coolingThresholdDays': ?coolingThresholdDays,
      'hotTierBypassModeEnabled': ?hotTierBypassModeEnabled,
      'tierAction': ?tierAction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coolingThresholdDays: pulumi.decodeOptionalInput(
        map['coolingThresholdDays'],
        pulumi.decodeInt,
      ),
      hotTierBypassModeEnabled: pulumi.decodeOptionalInput(
        map['hotTierBypassModeEnabled'],
        pulumi.decodeBool,
      ),
      tierAction: pulumi.decodeOptionalInput(
        map['tierAction'],
        pulumi.decodeString,
      ),
    );
  }
}
