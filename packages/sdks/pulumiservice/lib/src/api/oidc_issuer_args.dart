// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_auth_oidc_issuer_args_doc}
/// The set of arguments for OidcIssuer.
/// {@endtemplate}
/// {@macro pulumi_api_auth_oidc_issuer_args_doc}
class const OidcIssuerArgs({
  /// The OIDC issuer identifier
  final pulumi.Input<String?>? issuerId,

  /// The JSON Web Key Set for the OIDC issuer.
  final pulumi.Input<dynamic>? jwks,

  /// The maximum token expiration time in seconds.
  final pulumi.Input<int?>? maxExpiration,

  /// The display name of the OIDC issuer.
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// SHA-1 certificate thumbprints used to verify the OIDC issuer's TLS certificate.
  final pulumi.Input<List<String>?>? thumbprints,

  /// The URL of the OIDC issuer.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuerId': ?issuerId,
      'jwks': ?jwks,
      'maxExpiration': ?maxExpiration,
      'name': name,
      'orgName': orgName,
      'thumbprints': ?thumbprints,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerId: pulumi.decodeOptionalInput(
        map['issuerId'],
        pulumi.decodeString,
      ),
      jwks: pulumi.decodeOptionalInput(map['jwks'], (value) => value),
      maxExpiration: pulumi.decodeOptionalInput(
        map['maxExpiration'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      thumbprints: pulumi.decodeOptionalInput(
        map['thumbprints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
