// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_subscription_commercial_info_cloud_marketplace.dart';

class const ListingSubscriptionCommercialInfo({
  /// (Output)
  /// Cloud Marketplace commercial metadata for this subscription.
  /// Structure is documented below.
  final pulumi.Input<List<ListingSubscriptionCommercialInfoCloudMarketplace>?>?
  cloudMarketplaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudMarketplaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListingSubscriptionCommercialInfoCloudMarketplace>,
            List<Map<String, dynamic>>
          >(
            cloudMarketplaces,
            (value) =>
                pulumi.Input.encodeList<
                  ListingSubscriptionCommercialInfoCloudMarketplace,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudMarketplaces: pulumi.decodeOptionalInput(
        map['cloudMarketplaces'],
        (value) => pulumi.decodeObjectList(
          value,
          ListingSubscriptionCommercialInfoCloudMarketplace.fromMap,
        ),
      ),
    );
  }
}
