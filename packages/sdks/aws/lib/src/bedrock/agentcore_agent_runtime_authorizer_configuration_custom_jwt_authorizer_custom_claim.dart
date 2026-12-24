// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_agent_runtime_authorizer_configuration_custom_jwt_authorizer_custom_claim_authorizing_claim_match_value.dart';

class const AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerCustomClaim({
  /// Configuration block to define the value or values to match for and the relationship of the match. See `authorizingClaimMatchValue` below.
  required final pulumi.Input<
    AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue
  >
  authorizingClaimMatchValue,

  /// Name of the custom claim field to check.
  required final pulumi.Input<String> inboundTokenClaimName,

  /// Data type of the claim value to check for. Valid values are `STRING` and `STRING_ARRAY`.
  required final pulumi.Input<String> inboundTokenClaimValueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizingClaimMatchValue':
          pulumi.Input.mapInputValue<
            AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue,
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
        AgentcoreAgentRuntimeAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue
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
