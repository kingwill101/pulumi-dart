// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_restrictions_geo_restriction.dart';

class const DistributionRestrictions({
  required final pulumi.Input<DistributionRestrictionsGeoRestriction>
  geoRestriction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoRestriction':
          pulumi.Input.mapInputValue<
            DistributionRestrictionsGeoRestriction,
            Map<String, dynamic>
          >(geoRestriction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoRestriction: pulumi.decodeObjectInput(
        map['geoRestriction'],
        DistributionRestrictionsGeoRestriction.fromMap,
      ),
    );
  }
}
