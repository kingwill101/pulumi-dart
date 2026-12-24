// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'marketplace_saa_sinfo_response_marketplace_subscription.dart';

/// Marketplace SAAS Info of the resource.
class const MarketplaceSaaSInfoResponse({
  /// The Azure Subscription ID to which the Marketplace Subscription belongs and gets billed into.
  final pulumi.Input<String?>? billedAzureSubscriptionId,

  /// Marketplace Subscription Details: SAAS Name
  final pulumi.Input<String?>? marketplaceName,

  /// Marketplace Subscription Details: Resource URI
  final pulumi.Input<String?>? marketplaceResourceId,

  /// Marketplace Subscription Details: SaaS Subscription Status
  final pulumi.Input<String?>? marketplaceStatus,

  /// Marketplace Subscription
  final pulumi.Input<MarketplaceSaaSInfoResponseMarketplaceSubscription?>?
  marketplaceSubscription,

  /// Flag specifying if the Marketplace status is subscribed or not.
  final pulumi.Input<bool?>? subscribed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billedAzureSubscriptionId': ?billedAzureSubscriptionId,
      'marketplaceName': ?marketplaceName,
      'marketplaceResourceId': ?marketplaceResourceId,
      'marketplaceStatus': ?marketplaceStatus,
      'marketplaceSubscription':
          ?pulumi.Input.mapOptionalInputValue<
            MarketplaceSaaSInfoResponseMarketplaceSubscription,
            Map<String, dynamic>
          >(marketplaceSubscription, (value) => value.toMap()),
      'subscribed': ?subscribed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billedAzureSubscriptionId: pulumi.decodeOptionalInput(
        map['billedAzureSubscriptionId'],
        pulumi.decodeString,
      ),
      marketplaceName: pulumi.decodeOptionalInput(
        map['marketplaceName'],
        pulumi.decodeString,
      ),
      marketplaceResourceId: pulumi.decodeOptionalInput(
        map['marketplaceResourceId'],
        pulumi.decodeString,
      ),
      marketplaceStatus: pulumi.decodeOptionalInput(
        map['marketplaceStatus'],
        pulumi.decodeString,
      ),
      marketplaceSubscription: pulumi.decodeOptionalObjectInput(
        map['marketplaceSubscription'],
        MarketplaceSaaSInfoResponseMarketplaceSubscription.fromMap,
      ),
      subscribed: pulumi.decodeOptionalInput(
        map['subscribed'],
        pulumi.decodeBool,
      ),
    );
  }
}
