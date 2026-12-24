// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_default_action_jwt_validation_additional_claim.dart';

class const ListenerDefaultActionJwtValidation({
  /// Repeatable configuration block for additional claims to validate.
  final pulumi.Input<List<ListenerDefaultActionJwtValidationAdditionalClaim>?>?
  additionalClaims,

  /// Issuer of the JWT.
  required final pulumi.Input<String> issuer,

  /// JSON Web Key Set (JWKS) endpoint. This endpoint contains JSON Web Keys (JWK) that are used to validate signatures from the provider. This must be a full URL, including the HTTPS protocol, the domain, and the path.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> jwksEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListenerDefaultActionJwtValidationAdditionalClaim>,
            List<Map<String, dynamic>>
          >(
            additionalClaims,
            (value) =>
                pulumi.Input.encodeList<
                  ListenerDefaultActionJwtValidationAdditionalClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'issuer': issuer,
      'jwksEndpoint': jwksEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalClaims: pulumi.decodeOptionalInput(
        map['additionalClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          ListenerDefaultActionJwtValidationAdditionalClaim.fromMap,
        ),
      ),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      jwksEndpoint: pulumi.decodeInput(
        map['jwksEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
