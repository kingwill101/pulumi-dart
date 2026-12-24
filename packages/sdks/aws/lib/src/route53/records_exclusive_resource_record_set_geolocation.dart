// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecordsExclusiveResourceRecordSetGeolocation({
  /// Two-letter continent code.
  /// See the [AWS documentation](http://docs.aws.amazon.com/Route53/latest/APIReference/API_GetGeoLocation.html) for valid values.
  final pulumi.Input<String?>? continentCode,

  /// Two-letter country code.
  /// See the ISO standard linked from the [AWS documentation](http://docs.aws.amazon.com/Route53/latest/APIReference/API_GetGeoLocation.html) for valid values.
  final pulumi.Input<String?>? countryCode,

  /// Subdivision code.
  final pulumi.Input<String?>? subdivisionCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continentCode': ?continentCode,
      'countryCode': ?countryCode,
      'subdivisionCode': ?subdivisionCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continentCode: pulumi.decodeOptionalInput(
        map['continentCode'],
        pulumi.decodeString,
      ),
      countryCode: pulumi.decodeOptionalInput(
        map['countryCode'],
        pulumi.decodeString,
      ),
      subdivisionCode: pulumi.decodeOptionalInput(
        map['subdivisionCode'],
        pulumi.decodeString,
      ),
    );
  }
}
