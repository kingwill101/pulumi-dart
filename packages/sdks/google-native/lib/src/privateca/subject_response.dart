// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subject describes parts of a distinguished name that, in turn, describes the subject of the certificate.
class const SubjectResponse({
  /// The "common name" of the subject.
  required final pulumi.Input<String> commonName,

  /// The country code of the subject.
  required final pulumi.Input<String> countryCode,

  /// The locality or city of the subject.
  required final pulumi.Input<String> locality,

  /// The organization of the subject.
  required final pulumi.Input<String> organization,

  /// The organizational_unit of the subject.
  required final pulumi.Input<String> organizationalUnit,

  /// The postal code of the subject.
  required final pulumi.Input<String> postalCode,

  /// The province, territory, or regional state of the subject.
  required final pulumi.Input<String> province,

  /// The street address of the subject.
  required final pulumi.Input<String> streetAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonName': commonName,
      'countryCode': countryCode,
      'locality': locality,
      'organization': organization,
      'organizationalUnit': organizationalUnit,
      'postalCode': postalCode,
      'province': province,
      'streetAddress': streetAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonName: pulumi.decodeInput(map['commonName'], pulumi.decodeString),
      countryCode: pulumi.decodeInput(map['countryCode'], pulumi.decodeString),
      locality: pulumi.decodeInput(map['locality'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationalUnit: pulumi.decodeInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      postalCode: pulumi.decodeInput(map['postalCode'], pulumi.decodeString),
      province: pulumi.decodeInput(map['province'], pulumi.decodeString),
      streetAddress: pulumi.decodeInput(
        map['streetAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
