// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_custom_csr_custom_csr_args_doc}
/// The set of arguments for CustomCsr.
/// {@endtemplate}
/// {@macro pulumi_index_custom_csr_custom_csr_args_doc}
class const CustomCsrArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// The common name (domain) for the CSR. Must be at most 64 characters.
  required final pulumi.Input<String> commonName,

  /// Two-letter ISO 3166-1 alpha-2 country code.
  required final pulumi.Input<String> country,

  /// Optional description for the CSR.
  final pulumi.Input<String?>? description,

  /// Key algorithm to use for the CSR. Defaults to rsa2048 if not specified.
  /// Available values: "rsa2048", "p256v1".
  final pulumi.Input<String?>? keyType,

  /// City or locality name.
  required final pulumi.Input<String> locality,

  /// Human-readable name for the CSR.
  final pulumi.Input<String?>? name,

  /// Organization name.
  required final pulumi.Input<String> organization,

  /// Organizational unit name.
  final pulumi.Input<String?>? organizationalUnit,

  /// Subject Alternative Names for the CSR. At least one SAN is required.
  required final pulumi.Input<List<String>> sans,

  /// State or province name.
  required final pulumi.Input<String> state,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'commonName': commonName,
      'country': country,
      'description': ?description,
      'keyType': ?keyType,
      'locality': locality,
      'name': ?name,
      'organization': organization,
      'organizationalUnit': ?organizationalUnit,
      'sans': sans,
      'state': state,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      commonName: pulumi.decodeInput(map['commonName'], pulumi.decodeString),
      country: pulumi.decodeInput(map['country'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      keyType: pulumi.decodeOptionalInput(map['keyType'], pulumi.decodeString),
      locality: pulumi.decodeInput(map['locality'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      organizationalUnit: pulumi.decodeOptionalInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      sans: pulumi.decodeInput(
        map['sans'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
