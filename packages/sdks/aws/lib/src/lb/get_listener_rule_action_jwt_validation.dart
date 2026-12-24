// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_rule_action_jwt_validation_additional_claim.dart';

class const GetListenerRuleActionJwtValidation({
  /// Additional claims to validate.
  final pulumi.Input<List<GetListenerRuleActionJwtValidationAdditionalClaim>?>?
  additionalClaims,

  /// Issuer of the JWT.
  required final pulumi.Input<String> issuer,

  /// JSON Web Key Set (JWKS) endpoint.
  required final pulumi.Input<String> jwksEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleActionJwtValidationAdditionalClaim>,
            List<Map<String, dynamic>>
          >(
            additionalClaims,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleActionJwtValidationAdditionalClaim,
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
          GetListenerRuleActionJwtValidationAdditionalClaim.fromMap,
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
