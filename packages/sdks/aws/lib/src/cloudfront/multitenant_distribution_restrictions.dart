// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_restrictions_geo_restriction.dart';

class const MultitenantDistributionRestrictions({
  /// Geographic restriction configuration. See Geo Restriction below.
  required final pulumi.Input<MultitenantDistributionRestrictionsGeoRestriction>
  geoRestriction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoRestriction':
          pulumi.Input.mapInputValue<
            MultitenantDistributionRestrictionsGeoRestriction,
            Map<String, dynamic>
          >(geoRestriction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoRestriction: pulumi.decodeObjectInput(
        map['geoRestriction'],
        MultitenantDistributionRestrictionsGeoRestriction.fromMap,
      ),
    );
  }
}
