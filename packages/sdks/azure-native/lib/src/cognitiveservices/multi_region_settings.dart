// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_setting.dart';

/// The multiregion settings Cognitive Services account.
class const MultiRegionSettings({
  final pulumi.Input<List<RegionSetting>?>? regions,

  /// Multiregion routing methods.
  final pulumi.Input<dynamic>? routingMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionSetting>,
            List<Map<String, dynamic>>
          >(
            regions,
            (value) =>
                pulumi.Input.encodeList<RegionSetting, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'routingMethod': ?routingMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeObjectList(value, RegionSetting.fromMap),
      ),
      routingMethod: pulumi.decodeOptionalInput(
        map['routingMethod'],
        (value) => value,
      ),
    );
  }
}
