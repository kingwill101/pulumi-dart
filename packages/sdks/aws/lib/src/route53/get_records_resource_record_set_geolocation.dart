// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRecordsResourceRecordSetGeolocation({
  /// The two-letter code for the continent.
  required final pulumi.Input<String> continentCode,

  /// The two-letter code for a country.
  required final pulumi.Input<String> countryCode,

  /// The two-letter code for a state of the United States.
  required final pulumi.Input<String> subdivisionCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continentCode': continentCode,
      'countryCode': countryCode,
      'subdivisionCode': subdivisionCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continentCode: pulumi.decodeInput(
        map['continentCode'],
        pulumi.decodeString,
      ),
      countryCode: pulumi.decodeInput(map['countryCode'], pulumi.decodeString),
      subdivisionCode: pulumi.decodeInput(
        map['subdivisionCode'],
        pulumi.decodeString,
      ),
    );
  }
}
