// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jwt_claims_response.dart';
import 'secret_response.dart';

/// Parameters to support JSON Web Token (JWT) Profile for Oauth 2.0 Authorization Grant based authentication. See https://tools.ietf.org/html/rfc7523 for more details.
class const Oauth2JwtBearerResponse({
  /// Secret version reference containing a PKCS#8 PEM-encoded private key associated with the Client Certificate. This private key will be used to sign JWTs used for the jwt-bearer authorization grant. Specified in the form as: `projects/*/secrets/*/versions/*`.
  required final pulumi.Input<SecretResponse> clientKey,

  /// JwtClaims providers fields to generate the token.
  required final pulumi.Input<JwtClaimsResponse> jwtClaims,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientKey':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            clientKey,
            (value) => value.toMap(),
          ),
      'jwtClaims':
          pulumi.Input.mapInputValue<JwtClaimsResponse, Map<String, dynamic>>(
            jwtClaims,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientKey: pulumi.decodeObjectInput(
        map['clientKey'],
        SecretResponse.fromMap,
      ),
      jwtClaims: pulumi.decodeObjectInput(
        map['jwtClaims'],
        JwtClaimsResponse.fromMap,
      ),
    );
  }
}
