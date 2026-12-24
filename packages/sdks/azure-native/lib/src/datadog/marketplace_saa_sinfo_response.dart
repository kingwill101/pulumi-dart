// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Marketplace SAAS Info of the resource.
class const MarketplaceSaaSInfoResponse({
  /// The Azure Subscription ID to which the Marketplace Subscription belongs and gets billed into.
  final pulumi.Input<String?>? billedAzureSubscriptionId,

  /// Marketplace Subscription Details: SAAS Name
  final pulumi.Input<String?>? marketplaceName,

  /// Marketplace Subscription Details: SaaS Subscription Status
  final pulumi.Input<String?>? marketplaceStatus,

  /// Marketplace Subscription Id. This is a GUID-formatted string.
  final pulumi.Input<String?>? marketplaceSubscriptionId,

  /// Flag specifying if the Marketplace status is subscribed or not.
  final pulumi.Input<bool?>? subscribed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billedAzureSubscriptionId': ?billedAzureSubscriptionId,
      'marketplaceName': ?marketplaceName,
      'marketplaceStatus': ?marketplaceStatus,
      'marketplaceSubscriptionId': ?marketplaceSubscriptionId,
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
      marketplaceStatus: pulumi.decodeOptionalInput(
        map['marketplaceStatus'],
        pulumi.decodeString,
      ),
      marketplaceSubscriptionId: pulumi.decodeOptionalInput(
        map['marketplaceSubscriptionId'],
        pulumi.decodeString,
      ),
      subscribed: pulumi.decodeOptionalInput(
        map['subscribed'],
        pulumi.decodeBool,
      ),
    );
  }
}
