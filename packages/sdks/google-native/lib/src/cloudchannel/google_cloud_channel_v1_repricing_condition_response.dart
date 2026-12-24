// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_sku_group_condition_response.dart';

/// Represents the various repricing conditions you can use for a conditional override.
class const GoogleCloudChannelV1RepricingConditionResponse({
  /// SKU Group condition for override.
  required final pulumi.Input<GoogleCloudChannelV1SkuGroupConditionResponse>
  skuGroupCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'skuGroupCondition':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1SkuGroupConditionResponse,
            Map<String, dynamic>
          >(skuGroupCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skuGroupCondition: pulumi.decodeObjectInput(
        map['skuGroupCondition'],
        GoogleCloudChannelV1SkuGroupConditionResponse.fromMap,
      ),
    );
  }
}
