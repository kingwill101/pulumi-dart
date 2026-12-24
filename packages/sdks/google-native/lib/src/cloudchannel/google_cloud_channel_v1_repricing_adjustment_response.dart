// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_percentage_adjustment_response.dart';

/// A type that represents the various adjustments you can apply to a bill.
class const GoogleCloudChannelV1RepricingAdjustmentResponse({
  /// Flat markup or markdown on an entire bill.
  required final pulumi.Input<GoogleCloudChannelV1PercentageAdjustmentResponse>
  percentageAdjustment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentageAdjustment':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1PercentageAdjustmentResponse,
            Map<String, dynamic>
          >(percentageAdjustment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentageAdjustment: pulumi.decodeObjectInput(
        map['percentageAdjustment'],
        GoogleCloudChannelV1PercentageAdjustmentResponse.fromMap,
      ),
    );
  }
}
