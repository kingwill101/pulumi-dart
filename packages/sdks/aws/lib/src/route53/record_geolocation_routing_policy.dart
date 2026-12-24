// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecordGeolocationRoutingPolicy({
  /// A two-letter continent code. See http://docs.aws.amazon.com/Route53/latest/APIReference/API_GetGeoLocation.html for code details. Either `continent` or `country` must be specified.
  final pulumi.Input<String?>? continent,

  /// A two-character country code or `*` to indicate a default resource record set.
  final pulumi.Input<String?>? country,

  /// A subdivision code for a country.
  final pulumi.Input<String?>? subdivision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continent': ?continent,
      'country': ?country,
      'subdivision': ?subdivision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continent: pulumi.decodeOptionalInput(
        map['continent'],
        pulumi.decodeString,
      ),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      subdivision: pulumi.decodeOptionalInput(
        map['subdivision'],
        pulumi.decodeString,
      ),
    );
  }
}
