// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jwt_claims.dart';
import 'secret.dart';

/// Parameters to support JSON Web Token (JWT) Profile for Oauth 2.0 Authorization Grant based authentication. See https://tools.ietf.org/html/rfc7523 for more details.
class const Oauth2JwtBearer({
  /// Secret version reference containing a PKCS#8 PEM-encoded private key associated with the Client Certificate. This private key will be used to sign JWTs used for the jwt-bearer authorization grant. Specified in the form as: `projects/*/secrets/*/versions/*`.
  final pulumi.Input<Secret?>? clientKey,

  /// JwtClaims providers fields to generate the token.
  final pulumi.Input<JwtClaims?>? jwtClaims,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientKey':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            clientKey,
            (value) => value.toMap(),
          ),
      'jwtClaims':
          ?pulumi.Input.mapOptionalInputValue<JwtClaims, Map<String, dynamic>>(
            jwtClaims,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientKey: pulumi.decodeOptionalObjectInput(
        map['clientKey'],
        Secret.fromMap,
      ),
      jwtClaims: pulumi.decodeOptionalObjectInput(
        map['jwtClaims'],
        JwtClaims.fromMap,
      ),
    );
  }
}
