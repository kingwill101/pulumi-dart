// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_period.dart';
import 'google_cloud_channel_v1_renewal_settings_payment_plan.dart';

/// Renewal settings for renewable Offers.
class const GoogleCloudChannelV1RenewalSettings({
  /// If false, the plan will be completed at the end date.
  final pulumi.Input<bool?>? enableRenewal,

  /// Describes how frequently the reseller will be billed, such as once per month.
  final pulumi.Input<GoogleCloudChannelV1Period?>? paymentCycle,

  /// Describes how a reseller will be billed.
  final pulumi.Input<GoogleCloudChannelV1RenewalSettingsPaymentPlan?>?
  paymentPlan,

  /// If true and enable_renewal = true, the unit (for example seats or licenses) will be set to the number of active units at renewal time.
  final pulumi.Input<bool?>? resizeUnitCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableRenewal': ?enableRenewal,
      'paymentCycle':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudChannelV1Period,
            Map<String, dynamic>
          >(paymentCycle, (value) => value.toMap()),
      'paymentPlan':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudChannelV1RenewalSettingsPaymentPlan,
            String
          >(paymentPlan, (value) => value.wireValue),
      'resizeUnitCount': ?resizeUnitCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableRenewal: pulumi.decodeOptionalInput(
        map['enableRenewal'],
        pulumi.decodeBool,
      ),
      paymentCycle: pulumi.decodeOptionalObjectInput(
        map['paymentCycle'],
        GoogleCloudChannelV1Period.fromMap,
      ),
      paymentPlan: pulumi.decodeEnumOptionalInput(
        map['paymentPlan'],
        GoogleCloudChannelV1RenewalSettingsPaymentPlan.fromValue,
      ),
      resizeUnitCount: pulumi.decodeOptionalInput(
        map['resizeUnitCount'],
        pulumi.decodeBool,
      ),
    );
  }
}
