// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreReleaseAccessRequestSpecResponse({
  final pulumi.Input<String?>? city,
  final pulumi.Input<String?>? companyWebsite,
  final pulumi.Input<String?>? countryAndRegion,
  final pulumi.Input<String?>? email,
  final pulumi.Input<List<String>?>? engagements,
  final pulumi.Input<String?>? organizationName,
  final pulumi.Input<String?>? stateOrProvince,
  final pulumi.Input<String?>? streetAddress,
  final pulumi.Input<String?>? zipCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'city': ?city,
      'companyWebsite': ?companyWebsite,
      'countryAndRegion': ?countryAndRegion,
      'email': ?email,
      'engagements': ?engagements,
      'organizationName': ?organizationName,
      'stateOrProvince': ?stateOrProvince,
      'streetAddress': ?streetAddress,
      'zipCode': ?zipCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      city: pulumi.decodeOptionalInput(map['city'], pulumi.decodeString),
      companyWebsite: pulumi.decodeOptionalInput(
        map['companyWebsite'],
        pulumi.decodeString,
      ),
      countryAndRegion: pulumi.decodeOptionalInput(
        map['countryAndRegion'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      engagements: pulumi.decodeOptionalInput(
        map['engagements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationName: pulumi.decodeOptionalInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      stateOrProvince: pulumi.decodeOptionalInput(
        map['stateOrProvince'],
        pulumi.decodeString,
      ),
      streetAddress: pulumi.decodeOptionalInput(
        map['streetAddress'],
        pulumi.decodeString,
      ),
      zipCode: pulumi.decodeOptionalInput(map['zipCode'], pulumi.decodeString),
    );
  }
}
