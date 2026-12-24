// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_custom_claim_authorizing_claim_match_value_claim_match_value.dart';

class const RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValue({
  /// Operator used to match claim values. Valid values: `EQUALS`, `CONTAINS`, `CONTAINS_ANY`.
  required final pulumi.Input<String> claimMatchOperator,

  /// Value to match against. See below.
  required final pulumi.Input<
    RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValueClaimMatchValue
  >
  claimMatchValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimMatchOperator': claimMatchOperator,
      'claimMatchValue':
          pulumi.Input.mapInputValue<
            RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValueClaimMatchValue,
            Map<String, dynamic>
          >(claimMatchValue, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimMatchOperator: pulumi.decodeInput(
        map['claimMatchOperator'],
        pulumi.decodeString,
      ),
      claimMatchValue: pulumi.decodeObjectInput(
        map['claimMatchValue'],
        RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValueClaimMatchValue
            .fromMap,
      ),
    );
  }
}
