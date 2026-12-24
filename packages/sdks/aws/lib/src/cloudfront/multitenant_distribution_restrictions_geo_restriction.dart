// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionRestrictionsGeoRestriction({
  /// List of ISO 3166-1-alpha-2 country codes for which you want CloudFront either to distribute your content (`whitelist`) or not distribute your content (`blacklist`). Required when `restrictionType` is `whitelist` or `blacklist`.
  final pulumi.Input<List<String>?>? items,

  /// Method to restrict distribution of your content by country. Valid values are `none`, `whitelist`, and `blacklist`.
  required final pulumi.Input<String> restrictionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'items': ?items,
      'restrictionType': restrictionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      items: pulumi.decodeOptionalInput(
        map['items'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      restrictionType: pulumi.decodeInput(
        map['restrictionType'],
        pulumi.decodeString,
      ),
    );
  }
}
