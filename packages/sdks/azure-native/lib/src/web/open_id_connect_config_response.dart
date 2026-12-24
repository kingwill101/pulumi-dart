// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the endpoints used for the custom Open ID Connect provider.
class const OpenIdConnectConfigResponse({
  /// The endpoint to be used to make an authorization request.
  final pulumi.Input<String?>? authorizationEndpoint,

  /// The endpoint that provides the keys necessary to validate the token.
  final pulumi.Input<String?>? certificationUri,

  /// The endpoint that issues the token.
  final pulumi.Input<String?>? issuer,

  /// The endpoint to be used to request a token.
  final pulumi.Input<String?>? tokenEndpoint,

  /// The endpoint that contains all the configuration endpoints for the provider.
  final pulumi.Input<String?>? wellKnownOpenIdConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationEndpoint': ?authorizationEndpoint,
      'certificationUri': ?certificationUri,
      'issuer': ?issuer,
      'tokenEndpoint': ?tokenEndpoint,
      'wellKnownOpenIdConfiguration': ?wellKnownOpenIdConfiguration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationEndpoint: pulumi.decodeOptionalInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      certificationUri: pulumi.decodeOptionalInput(
        map['certificationUri'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      wellKnownOpenIdConfiguration: pulumi.decodeOptionalInput(
        map['wellKnownOpenIdConfiguration'],
        pulumi.decodeString,
      ),
    );
  }
}
