// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionTenantCustomizationsGeoRestriction({
  /// Set of ISO 3166-1-alpha-2 country codes for the restriction. Required if `restrictionType` is `whitelist` or `blacklist`.
  final pulumi.Input<List<String>?>? locations,

  /// Method to restrict distribution by country: `none`, `whitelist`, or `blacklist`.
  final pulumi.Input<String?>? restrictionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'restrictionType': ?restrictionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      restrictionType: pulumi.decodeOptionalInput(
        map['restrictionType'],
        pulumi.decodeString,
      ),
    );
  }
}
