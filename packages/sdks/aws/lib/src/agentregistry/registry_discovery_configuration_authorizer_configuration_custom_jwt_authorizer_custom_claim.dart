// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_custom_claim_authorizing_claim_match_value.dart';

class const RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim({
  /// Claim match criteria. See below.
  required final pulumi.Input<
    RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue
  >
  authorizingClaimMatchValue,

  /// Name of the claim to validate in the inbound JWT token. Must contain only letters, numbers, and the characters `_`, `.`, `-`, `:`.
  required final pulumi.Input<String> inboundTokenClaimName,

  /// Type of the claim value. Valid values: `STRING`, `STRING_ARRAY`.
  required final pulumi.Input<String> inboundTokenClaimValueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizingClaimMatchValue':
          pulumi.Input.mapInputValue<
            RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue,
            Map<String, dynamic>
          >(authorizingClaimMatchValue, (value) => value.toMap()),
      'inboundTokenClaimName': inboundTokenClaimName,
      'inboundTokenClaimValueType': inboundTokenClaimValueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizingClaimMatchValue: pulumi.decodeObjectInput(
        map['authorizingClaimMatchValue'],
        RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue
            .fromMap,
      ),
      inboundTokenClaimName: pulumi.decodeInput(
        map['inboundTokenClaimName'],
        pulumi.decodeString,
      ),
      inboundTokenClaimValueType: pulumi.decodeInput(
        map['inboundTokenClaimValueType'],
        pulumi.decodeString,
      ),
    );
  }
}
