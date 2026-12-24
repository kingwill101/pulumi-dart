// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_setting_response.dart';

/// The multiregion settings Cognitive Services account.
class const MultiRegionSettingsResponse({
  final pulumi.Input<List<RegionSettingResponse>?>? regions,

  /// Multiregion routing methods.
  final pulumi.Input<String?>? routingMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegionSettingResponse>,
            List<Map<String, dynamic>>
          >(
            regions,
            (value) =>
                pulumi.Input.encodeList<
                  RegionSettingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routingMethod': ?routingMethod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) =>
            pulumi.decodeObjectList(value, RegionSettingResponse.fromMap),
      ),
      routingMethod: pulumi.decodeOptionalInput(
        map['routingMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
