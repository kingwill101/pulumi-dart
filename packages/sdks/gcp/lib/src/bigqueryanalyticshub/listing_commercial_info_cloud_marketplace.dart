// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingCommercialInfoCloudMarketplace({
  /// (Output)
  /// Commercial state of the Marketplace Data Product.
  /// Possible values: COMMERCIAL_STATE_UNSPECIFIED, ONBOARDING, ACTIVE
  final pulumi.Input<String?>? commercialState,

  /// (Output)
  /// Resource name of the commercial service associated with the Marketplace Data Product. e.g. example.com
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commercialState': ?commercialState,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commercialState: pulumi.decodeOptionalInput(
        map['commercialState'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
