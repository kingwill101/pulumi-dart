// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_sku_group_condition.dart';

/// Represents the various repricing conditions you can use for a conditional override.
class const GoogleCloudChannelV1RepricingCondition({
  /// SKU Group condition for override.
  final pulumi.Input<GoogleCloudChannelV1SkuGroupCondition?>? skuGroupCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'skuGroupCondition':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudChannelV1SkuGroupCondition,
            Map<String, dynamic>
          >(skuGroupCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skuGroupCondition: pulumi.decodeOptionalObjectInput(
        map['skuGroupCondition'],
        GoogleCloudChannelV1SkuGroupCondition.fromMap,
      ),
    );
  }
}
