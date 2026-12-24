// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SelfSignedCertSubject({
  /// Distinguished name: `CN`
  final pulumi.Input<String?>? commonName,

  /// Distinguished name: `C`
  final pulumi.Input<String?>? country,

  /// ASN.1 Object Identifier (OID): `1.2.840.113549.1.9.1`
  final pulumi.Input<String?>? emailAddress,

  /// Distinguished name: `L`
  final pulumi.Input<String?>? locality,

  /// Distinguished name: `O`
  final pulumi.Input<String?>? organization,

  /// Distinguished name: `OU`
  final pulumi.Input<String?>? organizationalUnit,

  /// Distinguished name: `PC`
  final pulumi.Input<String?>? postalCode,

  /// Distinguished name: `ST`
  final pulumi.Input<String?>? province,

  /// Distinguished name: `SERIALNUMBER`
  final pulumi.Input<String?>? serialNumber,

  /// Distinguished name: `STREET`
  final pulumi.Input<List<String>?>? streetAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonName': ?commonName,
      'country': ?country,
      'emailAddress': ?emailAddress,
      'locality': ?locality,
      'organization': ?organization,
      'organizationalUnit': ?organizationalUnit,
      'postalCode': ?postalCode,
      'province': ?province,
      'serialNumber': ?serialNumber,
      'streetAddresses': ?streetAddresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      emailAddress: pulumi.decodeOptionalInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      locality: pulumi.decodeOptionalInput(
        map['locality'],
        pulumi.decodeString,
      ),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationalUnit: pulumi.decodeOptionalInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      postalCode: pulumi.decodeOptionalInput(
        map['postalCode'],
        pulumi.decodeString,
      ),
      province: pulumi.decodeOptionalInput(
        map['province'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      streetAddresses: pulumi.decodeOptionalInput(
        map['streetAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
