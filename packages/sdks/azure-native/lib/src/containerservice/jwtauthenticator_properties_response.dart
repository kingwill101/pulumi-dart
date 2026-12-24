// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jwtauthenticator_claim_mappings_response.dart';
import 'jwtauthenticator_issuer_response.dart';
import 'jwtauthenticator_validation_rule_response.dart';

/// The properties of JWTAuthenticator. For details on how to configure the properties of a JWT authenticator, please refer to the Kubernetes documentation: https://kubernetes.io/docs/reference/access-authn-authz/authentication/#using-authentication-configuration. Please note that not all fields available in the Kubernetes documentation are supported by AKS. For troubleshooting, please see https://aka.ms/aks-external-issuers-docs.
class const JWTAuthenticatorPropertiesResponse({
  /// The mappings that define how user attributes are extracted from the token claims.
  required final pulumi.Input<JWTAuthenticatorClaimMappingsResponse>
  claimMappings,

  /// The rules that are applied to validate token claims to authenticate users. All the expressions must evaluate to true for validation to succeed.
  final pulumi.Input<List<JWTAuthenticatorValidationRuleResponse>?>?
  claimValidationRules,

  /// The JWT OIDC issuer details.
  required final pulumi.Input<JWTAuthenticatorIssuerResponse> issuer,

  /// The current provisioning state of the JWT authenticator.
  required final pulumi.Input<String> provisioningState,

  /// The rules that are applied to the mapped user before completing authentication. All the expressions must evaluate to true for validation to succeed.
  final pulumi.Input<List<JWTAuthenticatorValidationRuleResponse>?>?
  userValidationRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimMappings':
          pulumi.Input.mapInputValue<
            JWTAuthenticatorClaimMappingsResponse,
            Map<String, dynamic>
          >(claimMappings, (value) => value.toMap()),
      'claimValidationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<JWTAuthenticatorValidationRuleResponse>,
            List<Map<String, dynamic>>
          >(
            claimValidationRules,
            (value) =>
                pulumi.Input.encodeList<
                  JWTAuthenticatorValidationRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'issuer':
          pulumi.Input.mapInputValue<
            JWTAuthenticatorIssuerResponse,
            Map<String, dynamic>
          >(issuer, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'userValidationRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<JWTAuthenticatorValidationRuleResponse>,
            List<Map<String, dynamic>>
          >(
            userValidationRules,
            (value) =>
                pulumi.Input.encodeList<
                  JWTAuthenticatorValidationRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimMappings: pulumi.decodeObjectInput(
        map['claimMappings'],
        JWTAuthenticatorClaimMappingsResponse.fromMap,
      ),
      claimValidationRules: pulumi.decodeOptionalInput(
        map['claimValidationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          JWTAuthenticatorValidationRuleResponse.fromMap,
        ),
      ),
      issuer: pulumi.decodeObjectInput(
        map['issuer'],
        JWTAuthenticatorIssuerResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      userValidationRules: pulumi.decodeOptionalInput(
        map['userValidationRules'],
        (value) => pulumi.decodeObjectList(
          value,
          JWTAuthenticatorValidationRuleResponse.fromMap,
        ),
      ),
    );
  }
}
