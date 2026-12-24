// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'marketplace_plan_response.dart';

class const MarketplaceSubscriptionPropertiesResponse({
  /// Marketplace Plan associated with the Marketplace Subscription.
  required final pulumi.Input<MarketplacePlanResponse> marketplacePlan,

  /// Current status of the Marketplace Subscription.
  required final pulumi.Input<String> marketplaceSubscriptionStatus,

  /// [Required] Target Marketplace Model ID to create a Marketplace Subscription for.
  required final pulumi.Input<String> modelId,

  /// Provisioning State of the Marketplace Subscription.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'marketplacePlan':
          pulumi.Input.mapInputValue<
            MarketplacePlanResponse,
            Map<String, dynamic>
          >(marketplacePlan, (value) => value.toMap()),
      'marketplaceSubscriptionStatus': marketplaceSubscriptionStatus,
      'modelId': modelId,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      marketplacePlan: pulumi.decodeObjectInput(
        map['marketplacePlan'],
        MarketplacePlanResponse.fromMap,
      ),
      marketplaceSubscriptionStatus: pulumi.decodeInput(
        map['marketplaceSubscriptionStatus'],
        pulumi.decodeString,
      ),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
