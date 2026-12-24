// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomCsr resources.
class const CustomCsrState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Account identifier associated with this CSR.
  final pulumi.Input<String?>? accountTag,

  /// The common name (domain) for the CSR. Must be at most 64 characters.
  final pulumi.Input<String?>? commonName,

  /// Two-letter ISO 3166-1 alpha-2 country code.
  final pulumi.Input<String?>? country,

  /// When the CSR was created.
  final pulumi.Input<String?>? createdAt,

  /// The PEM-encoded Certificate Signing Request.
  final pulumi.Input<String?>? csr,

  /// Optional description for the CSR.
  final pulumi.Input<String?>? description,

  /// Key algorithm to use for the CSR. Defaults to rsa2048 if not specified.
  /// Available values: "rsa2048", "p256v1".
  final pulumi.Input<String?>? keyType,

  /// City or locality name.
  final pulumi.Input<String?>? locality,

  /// Human-readable name for the CSR.
  final pulumi.Input<String?>? name,

  /// Organization name.
  final pulumi.Input<String?>? organization,

  /// Organizational unit name.
  final pulumi.Input<String?>? organizationalUnit,

  /// Subject Alternative Names for the CSR. At least one SAN is required.
  final pulumi.Input<List<String>?>? sans,

  /// State or province name.
  final pulumi.Input<String?>? state,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountTag': ?accountTag,
      'commonName': ?commonName,
      'country': ?country,
      'createdAt': ?createdAt,
      'csr': ?csr,
      'description': ?description,
      'keyType': ?keyType,
      'locality': ?locality,
      'name': ?name,
      'organization': ?organization,
      'organizationalUnit': ?organizationalUnit,
      'sans': ?sans,
      'state': ?state,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      accountTag: pulumi.decodeOptionalInput(
        map['accountTag'],
        pulumi.decodeString,
      ),
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      country: pulumi.decodeOptionalInput(map['country'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      csr: pulumi.decodeOptionalInput(map['csr'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      keyType: pulumi.decodeOptionalInput(map['keyType'], pulumi.decodeString),
      locality: pulumi.decodeOptionalInput(
        map['locality'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptionalInput(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationalUnit: pulumi.decodeOptionalInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      sans: pulumi.decodeOptionalInput(
        map['sans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
