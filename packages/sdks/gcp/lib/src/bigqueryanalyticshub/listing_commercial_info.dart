// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_commercial_info_cloud_marketplace.dart';

class const ListingCommercialInfo({
  /// (Output)
  /// Details of the Marketplace Data Product associated with the Listing.
  /// Structure is documented below.
  final pulumi.Input<List<ListingCommercialInfoCloudMarketplace>?>?
  cloudMarketplaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudMarketplaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListingCommercialInfoCloudMarketplace>,
            List<Map<String, dynamic>>
          >(
            cloudMarketplaces,
            (value) =>
                pulumi.Input.encodeList<
                  ListingCommercialInfoCloudMarketplace,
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
          ListingCommercialInfoCloudMarketplace.fromMap,
        ),
      ),
    );
  }
}
