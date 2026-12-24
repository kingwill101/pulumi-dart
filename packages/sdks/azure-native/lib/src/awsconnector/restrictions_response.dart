// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'geo_restriction_response.dart';

/// Definition of Restrictions
class const RestrictionsResponse({
  /// A complex type that controls the countries in which your content is distributed. CF determines the location of your users using ``MaxMind`` GeoIP databases. To disable geo restriction, remove the [Restrictions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-cloudfront-distribution-distributionconfig.html#cfn-cloudfront-distribution-distributionconfig-restrictions) property from your stack template. A complex type that controls the countries in which your content is distributed. CF determines the location of your users using ``MaxMind`` GeoIP databases. To disable geo restriction, remove the [Restrictions](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-cloudfront-distribution-distributionconfig.html#cfn-cloudfront-distribution-distributionconfig-restrictions) property from your stack template.
  final pulumi.Input<GeoRestrictionResponse?>? geoRestriction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geoRestriction':
          ?pulumi.Input.mapOptionalInputValue<
            GeoRestrictionResponse,
            Map<String, dynamic>
          >(geoRestriction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geoRestriction: pulumi.decodeOptionalObjectInput(
        map['geoRestriction'],
        GeoRestrictionResponse.fromMap,
      ),
    );
  }
}
