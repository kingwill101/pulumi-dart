// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_percentage_adjustment.dart';

/// A type that represents the various adjustments you can apply to a bill.
class const GoogleCloudChannelV1RepricingAdjustment({
  /// Flat markup or markdown on an entire bill.
  final pulumi.Input<GoogleCloudChannelV1PercentageAdjustment?>?
  percentageAdjustment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentageAdjustment':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudChannelV1PercentageAdjustment,
            Map<String, dynamic>
          >(percentageAdjustment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentageAdjustment: pulumi.decodeOptionalObjectInput(
        map['percentageAdjustment'],
        GoogleCloudChannelV1PercentageAdjustment.fromMap,
      ),
    );
  }
}
