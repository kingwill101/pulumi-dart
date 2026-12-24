// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_repricing_adjustment_response.dart';
import 'google_cloud_channel_v1_repricing_condition_response.dart';

/// Specifies the override to conditionally apply.
class const GoogleCloudChannelV1ConditionalOverrideResponse({
  /// Information about the applied override's adjustment.
  required final pulumi.Input<GoogleCloudChannelV1RepricingAdjustmentResponse>
  adjustment,

  /// The RebillingBasis to use for the applied override. Shows the relative cost based on your repricing costs.
  required final pulumi.Input<String> rebillingBasis,

  /// Specifies the condition which, if met, will apply the override.
  required final pulumi.Input<GoogleCloudChannelV1RepricingConditionResponse>
  repricingCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adjustment':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1RepricingAdjustmentResponse,
            Map<String, dynamic>
          >(adjustment, (value) => value.toMap()),
      'rebillingBasis': rebillingBasis,
      'repricingCondition':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1RepricingConditionResponse,
            Map<String, dynamic>
          >(repricingCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adjustment: pulumi.decodeObjectInput(
        map['adjustment'],
        GoogleCloudChannelV1RepricingAdjustmentResponse.fromMap,
      ),
      rebillingBasis: pulumi.decodeInput(
        map['rebillingBasis'],
        pulumi.decodeString,
      ),
      repricingCondition: pulumi.decodeObjectInput(
        map['repricingCondition'],
        GoogleCloudChannelV1RepricingConditionResponse.fromMap,
      ),
    );
  }
}
