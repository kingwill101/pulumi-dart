// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_action_jwt_validation_additional_claim.dart';

class const ListenerRuleActionJwtValidation({
  /// Repeatable configuration block for additional claims to validate.
  final pulumi.Input<List<ListenerRuleActionJwtValidationAdditionalClaim>?>?
  additionalClaims,

  /// Issuer of the JWT.
  required final pulumi.Input<String> issuer,

  /// JSON Web Key Set (JWKS) endpoint. This endpoint contains JSON Web Keys (JWK) that are used to validate signatures from the provider. This must be a full URL, including the HTTPS protocol, the domain, and the path.
  required final pulumi.Input<String> jwksEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListenerRuleActionJwtValidationAdditionalClaim>,
            List<Map<String, dynamic>>
          >(
            additionalClaims,
            (value) =>
                pulumi.Input.encodeList<
                  ListenerRuleActionJwtValidationAdditionalClaim,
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
          ListenerRuleActionJwtValidationAdditionalClaim.fromMap,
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
