// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkloadIdentityPoolOpenidConfig.
class const GetWorkloadIdentityPoolOpenidConfigResult({
  /// URL pointing to an authorization endpoint under this issuer.
  final String? authorizationEndpoint,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// JSON array containing a list of the JWS signing algorithms (alg values) supported by the OP for the ID token to encode the claims in a JWT [JWT].
  final List<String>? idTokenSigningAlgValuesSupporteds,

  /// URL using the https scheme with no query or fragment components that the OP asserts as its issuer identifier.
  final String? issuer,

  /// URL of the OP's JWK Set [JWK] document, which MUST use the https scheme.
  final String? jwksUri,
  final String? resourceName,

  /// JSON array containing a list of the OAuth 2.0 responseType values that this OP supports.
  final List<String>? responseTypesSupporteds,

  /// JSON array containing a list of the subject identifier types that this OP supports.
  final List<String>? subjectTypesSupporteds,

  /// URL pointing to a token endpoint under this issuer.
  final String? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationEndpoint': ?authorizationEndpoint,
      'id': ?id,
      'idTokenSigningAlgValuesSupporteds': ?idTokenSigningAlgValuesSupporteds,
      'issuer': ?issuer,
      'jwksUri': ?jwksUri,
      'resourceName': ?resourceName,
      'responseTypesSupporteds': ?responseTypesSupporteds,
      'subjectTypesSupporteds': ?subjectTypesSupporteds,
      'tokenEndpoint': ?tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationEndpoint: pulumi.decodeOptional(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idTokenSigningAlgValuesSupporteds: pulumi.decodeOptional(
        map['idTokenSigningAlgValuesSupporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      jwksUri: pulumi.decodeOptional(map['jwksUri'], pulumi.decodeString),
      resourceName: pulumi.decodeOptional(
        map['resourceName'],
        pulumi.decodeString,
      ),
      responseTypesSupporteds: pulumi.decodeOptional(
        map['responseTypesSupporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subjectTypesSupporteds: pulumi.decodeOptional(
        map['subjectTypesSupporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenEndpoint: pulumi.decodeOptional(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
