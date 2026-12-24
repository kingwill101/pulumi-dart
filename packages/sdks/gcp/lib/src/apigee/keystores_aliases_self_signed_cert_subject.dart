// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeystoresAliasesSelfSignedCertSubject({
  /// Common name of the organization. Maximum length is 64 characters.
  final pulumi.Input<String?>? commonName,

  /// Two-letter country code. Example, IN for India, US for United States of America.
  final pulumi.Input<String?>? countryCode,

  /// Email address. Max 255 characters.
  final pulumi.Input<String?>? email,

  /// City or town name. Maximum length is 128 characters.
  final pulumi.Input<String?>? locality,

  /// Organization name. Maximum length is 64 characters.
  final pulumi.Input<String?>? org,

  /// Organization team name. Maximum length is 64 characters.
  final pulumi.Input<String?>? orgUnit,

  /// State or district name. Maximum length is 128 characters.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonName': ?commonName,
      'countryCode': ?countryCode,
      'email': ?email,
      'locality': ?locality,
      'org': ?org,
      'orgUnit': ?orgUnit,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      countryCode: pulumi.decodeOptionalInput(
        map['countryCode'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      locality: pulumi.decodeOptionalInput(
        map['locality'],
        pulumi.decodeString,
      ),
      org: pulumi.decodeOptionalInput(map['org'], pulumi.decodeString),
      orgUnit: pulumi.decodeOptionalInput(map['orgUnit'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
