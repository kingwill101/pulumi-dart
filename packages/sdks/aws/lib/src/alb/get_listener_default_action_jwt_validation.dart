// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_default_action_jwt_validation_additional_claim.dart';

class const GetListenerDefaultActionJwtValidation({
  required final pulumi.Input<
    List<GetListenerDefaultActionJwtValidationAdditionalClaim>
  >
  additionalClaims,
  required final pulumi.Input<String> issuer,
  required final pulumi.Input<String> jwksEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalClaims':
          pulumi.Input.mapInputValue<
            List<GetListenerDefaultActionJwtValidationAdditionalClaim>,
            List<Map<String, dynamic>>
          >(
            additionalClaims,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerDefaultActionJwtValidationAdditionalClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'issuer': issuer,
      'jwksEndpoint': jwksEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalClaims: pulumi.decodeInput(
        map['additionalClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerDefaultActionJwtValidationAdditionalClaim.fromMap,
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
