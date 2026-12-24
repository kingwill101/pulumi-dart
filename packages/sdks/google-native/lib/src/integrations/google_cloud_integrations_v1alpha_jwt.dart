// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents JSON web token(JWT), which is a compact, URL-safe means of representing claims to be transferred between two parties, enabling the claims to be digitally signed or integrity protected.
class const GoogleCloudIntegrationsV1alphaJwt({
  /// The token calculated by the header, payload and signature.
  final pulumi.Input<String?>? jwt,

  /// Identifies which algorithm is used to generate the signature.
  final pulumi.Input<String?>? jwtHeader,

  /// Contains a set of claims. The JWT specification defines seven Registered Claim Names which are the standard fields commonly included in tokens. Custom claims are usually also included, depending on the purpose of the token.
  final pulumi.Input<String?>? jwtPayload,

  /// User's pre-shared secret to sign the token.
  final pulumi.Input<String?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jwt': ?jwt,
      'jwtHeader': ?jwtHeader,
      'jwtPayload': ?jwtPayload,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jwt: pulumi.decodeOptionalInput(map['jwt'], pulumi.decodeString),
      jwtHeader: pulumi.decodeOptionalInput(
        map['jwtHeader'],
        pulumi.decodeString,
      ),
      jwtPayload: pulumi.decodeOptionalInput(
        map['jwtPayload'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
    );
  }
}
