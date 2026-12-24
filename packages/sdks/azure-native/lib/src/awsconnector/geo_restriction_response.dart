// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of GeoRestriction
class const GeoRestrictionResponse({
  /// A complex type that contains a ``Location`` element for each country in which you want CloudFront either to distribute your content or not distribute your content.
  final pulumi.Input<List<String>?>? locations,

  /// The method that you want to use to restrict distribution of your content by country.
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
