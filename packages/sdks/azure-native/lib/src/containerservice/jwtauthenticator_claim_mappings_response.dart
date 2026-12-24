// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'jwtauthenticator_claim_mapping_expression_response.dart';
import 'jwtauthenticator_extra_claim_mapping_expression_response.dart';

/// The claim mappings for JWTAuthenticator.
class const JWTAuthenticatorClaimMappingsResponse({
  /// The expression to extract extra attribute from the token claims. When not provided, no extra attributes are extracted from the token claims.
  final pulumi.Input<
    List<JWTAuthenticatorExtraClaimMappingExpressionResponse>?
  >?
  extra,

  /// The expression to extract groups attribute from the token claims. When not provided, no groups are extracted from the token claims.
  final pulumi.Input<JWTAuthenticatorClaimMappingExpressionResponse?>? groups,

  /// The expression to extract uid attribute from the token claims. When not provided, no uid is extracted from the token claims.
  final pulumi.Input<JWTAuthenticatorClaimMappingExpressionResponse?>? uid,

  /// The expression to extract username attribute from the token claims.
  required final pulumi.Input<JWTAuthenticatorClaimMappingExpressionResponse>
  username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extra':
          ?pulumi.Input.mapOptionalInputValue<
            List<JWTAuthenticatorExtraClaimMappingExpressionResponse>,
            List<Map<String, dynamic>>
          >(
            extra,
            (value) =>
                pulumi.Input.encodeList<
                  JWTAuthenticatorExtraClaimMappingExpressionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groups':
          ?pulumi.Input.mapOptionalInputValue<
            JWTAuthenticatorClaimMappingExpressionResponse,
            Map<String, dynamic>
          >(groups, (value) => value.toMap()),
      'uid':
          ?pulumi.Input.mapOptionalInputValue<
            JWTAuthenticatorClaimMappingExpressionResponse,
            Map<String, dynamic>
          >(uid, (value) => value.toMap()),
      'username':
          pulumi.Input.mapInputValue<
            JWTAuthenticatorClaimMappingExpressionResponse,
            Map<String, dynamic>
          >(username, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extra: pulumi.decodeOptionalInput(
        map['extra'],
        (value) => pulumi.decodeObjectList(
          value,
          JWTAuthenticatorExtraClaimMappingExpressionResponse.fromMap,
        ),
      ),
      groups: pulumi.decodeOptionalObjectInput(
        map['groups'],
        JWTAuthenticatorClaimMappingExpressionResponse.fromMap,
      ),
      uid: pulumi.decodeOptionalObjectInput(
        map['uid'],
        JWTAuthenticatorClaimMappingExpressionResponse.fromMap,
      ),
      username: pulumi.decodeObjectInput(
        map['username'],
        JWTAuthenticatorClaimMappingExpressionResponse.fromMap,
      ),
    );
  }
}
