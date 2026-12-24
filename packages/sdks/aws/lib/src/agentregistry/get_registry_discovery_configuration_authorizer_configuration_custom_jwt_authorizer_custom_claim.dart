// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_custom_claim_authorizing_claim_match_value.dart';

class const GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim({
  /// Claim match criteria. See below.
  required final pulumi.Input<
    List<
      GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue
    >
  >
  authorizingClaimMatchValues,

  /// Name of the claim validated in the inbound JWT token.
  required final pulumi.Input<String> inboundTokenClaimName,

  /// Type of the claim value. Valid values: `STRING`, `STRING_ARRAY`.
  required final pulumi.Input<String> inboundTokenClaimValueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizingClaimMatchValues':
          pulumi.Input.mapInputValue<
            List<
              GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue
            >,
            List<Map<String, dynamic>>
          >(
            authorizingClaimMatchValues,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inboundTokenClaimName': inboundTokenClaimName,
      'inboundTokenClaimValueType': inboundTokenClaimValueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizingClaimMatchValues: pulumi.decodeInput(
        map['authorizingClaimMatchValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue
              .fromMap,
        ),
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
