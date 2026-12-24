// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionRestrictionsGeoRestriction({
  /// [ISO 3166-1-alpha-2 codes](http://www.iso.org/iso/country_codes/iso_3166_code_lists/country_names_and_code_elements.htm) for which you want CloudFront either to distribute your content (`whitelist`) or not distribute your content (`blacklist`). If the type is specified as `none` an empty array can be used.
  final pulumi.Input<List<String>?>? locations,

  /// Method that you want to use to restrict distribution of your content by country: `none`, `whitelist`, or `blacklist`.
  required final pulumi.Input<String> restrictionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locations': ?locations,
      'restrictionType': restrictionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      restrictionType: pulumi.decodeInput(
        map['restrictionType'],
        pulumi.decodeString,
      ),
    );
  }
}
