// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_conditional_override_rebilling_basis.dart';
import 'google_cloud_channel_v1_repricing_adjustment.dart';
import 'google_cloud_channel_v1_repricing_condition.dart';

/// Specifies the override to conditionally apply.
class const GoogleCloudChannelV1ConditionalOverride({
  /// Information about the applied override's adjustment.
  required final pulumi.Input<GoogleCloudChannelV1RepricingAdjustment>
  adjustment,

  /// The RebillingBasis to use for the applied override. Shows the relative cost based on your repricing costs.
  required final pulumi.Input<
    GoogleCloudChannelV1ConditionalOverrideRebillingBasis
  >
  rebillingBasis,

  /// Specifies the condition which, if met, will apply the override.
  required final pulumi.Input<GoogleCloudChannelV1RepricingCondition>
  repricingCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adjustment':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1RepricingAdjustment,
            Map<String, dynamic>
          >(adjustment, (value) => value.toMap()),
      'rebillingBasis':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1ConditionalOverrideRebillingBasis,
            String
          >(rebillingBasis, (value) => value.wireValue),
      'repricingCondition':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1RepricingCondition,
            Map<String, dynamic>
          >(repricingCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adjustment: pulumi.decodeObjectInput(
        map['adjustment'],
        GoogleCloudChannelV1RepricingAdjustment.fromMap,
      ),
      rebillingBasis: pulumi.decodeEnumInput(
        map['rebillingBasis'],
        GoogleCloudChannelV1ConditionalOverrideRebillingBasis.fromValue,
      ),
      repricingCondition: pulumi.decodeObjectInput(
        map['repricingCondition'],
        GoogleCloudChannelV1RepricingCondition.fromMap,
      ),
    );
  }
}
