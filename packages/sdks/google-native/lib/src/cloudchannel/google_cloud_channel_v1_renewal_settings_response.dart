// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_period_response.dart';

/// Renewal settings for renewable Offers.
class const GoogleCloudChannelV1RenewalSettingsResponse({
  /// If false, the plan will be completed at the end date.
  required final pulumi.Input<bool> enableRenewal,

  /// Describes how frequently the reseller will be billed, such as once per month.
  required final pulumi.Input<GoogleCloudChannelV1PeriodResponse> paymentCycle,

  /// Describes how a reseller will be billed.
  required final pulumi.Input<String> paymentPlan,

  /// If true and enable_renewal = true, the unit (for example seats or licenses) will be set to the number of active units at renewal time.
  required final pulumi.Input<bool> resizeUnitCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableRenewal': enableRenewal,
      'paymentCycle':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1PeriodResponse,
            Map<String, dynamic>
          >(paymentCycle, (value) => value.toMap()),
      'paymentPlan': paymentPlan,
      'resizeUnitCount': resizeUnitCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableRenewal: pulumi.decodeInput(
        map['enableRenewal'],
        pulumi.decodeBool,
      ),
      paymentCycle: pulumi.decodeObjectInput(
        map['paymentCycle'],
        GoogleCloudChannelV1PeriodResponse.fromMap,
      ),
      paymentPlan: pulumi.decodeInput(map['paymentPlan'], pulumi.decodeString),
      resizeUnitCount: pulumi.decodeInput(
        map['resizeUnitCount'],
        pulumi.decodeBool,
      ),
    );
  }
}
