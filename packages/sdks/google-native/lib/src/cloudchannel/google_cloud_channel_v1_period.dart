// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_period_period_type.dart';

/// Represents period in days/months/years.
class const GoogleCloudChannelV1Period({
  /// Total duration of Period Type defined.
  final pulumi.Input<int?>? duration,

  /// Period Type.
  final pulumi.Input<GoogleCloudChannelV1PeriodPeriodType?>? periodType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'periodType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudChannelV1PeriodPeriodType,
            String
          >(periodType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(map['duration'], pulumi.decodeInt),
      periodType: pulumi.decodeEnumOptionalInput(
        map['periodType'],
        GoogleCloudChannelV1PeriodPeriodType.fromValue,
      ),
    );
  }
}
