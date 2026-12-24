// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_authorizer_configuration_custom_jwt_authorizer_allowed_workload_configuration.dart';
import 'agentcore_harness_authorizer_configuration_custom_jwt_authorizer_custom_claim.dart';
import 'agentcore_harness_authorizer_configuration_custom_jwt_authorizer_private_endpoint.dart';
import 'agentcore_harness_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override.dart';

class const AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizer({
  /// Set of allowed audience values for JWT token validation.
  final pulumi.Input<List<String>?>? allowedAudiences,

  /// Set of allowed client IDs for JWT token validation.
  final pulumi.Input<List<String>?>? allowedClients,

  /// Set of scopes that are allowed to access the token.
  final pulumi.Input<List<String>?>? allowedScopes,

  /// Configuration restricting which workloads may use this authorizer. See `allowedWorkloadConfiguration` Block below.
  final pulumi.Input<
    AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerAllowedWorkloadConfiguration?
  >?
  allowedWorkloadConfiguration,

  /// Repeatable block to define a custom claim validation name, value, and operation. See `customClaim` Block below.
  final pulumi.Input<
    List<AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerCustomClaim>?
  >?
  customClaims,

  /// URL used to fetch OpenID Connect configuration or authorization server metadata. Must end with `.well-known/openid-configuration`.
  required final pulumi.Input<String> discoveryUrl,

  /// Private endpoint used to reach the authorization server. See `privateEndpoint` Block below.
  final pulumi.Input<
    AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint?
  >?
  privateEndpoint,

  /// Overrides for the private endpoints used to reach the authorization server. See `privateEndpointOverrides` Block below.
  final pulumi.Input<
    List<
      AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride
    >?
  >?
  privateEndpointOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAudiences': ?allowedAudiences,
      'allowedClients': ?allowedClients,
      'allowedScopes': ?allowedScopes,
      'allowedWorkloadConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerAllowedWorkloadConfiguration,
            Map<String, dynamic>
          >(allowedWorkloadConfiguration, (value) => value.toMap()),
      'customClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerCustomClaim
            >,
            List<Map<String, dynamic>>
          >(
            customClaims,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerCustomClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discoveryUrl': discoveryUrl,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateEndpointOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride
            >,
            List<Map<String, dynamic>>
          >(
            privateEndpointOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAudiences: pulumi.decodeOptionalInput(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedClients: pulumi.decodeOptionalInput(
        map['allowedClients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedScopes: pulumi.decodeOptionalInput(
        map['allowedScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedWorkloadConfiguration: pulumi.decodeOptionalObjectInput(
        map['allowedWorkloadConfiguration'],
        AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerAllowedWorkloadConfiguration
            .fromMap,
      ),
      customClaims: pulumi.decodeOptionalInput(
        map['customClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerCustomClaim
              .fromMap,
        ),
      ),
      discoveryUrl: pulumi.decodeInput(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint
            .fromMap,
      ),
      privateEndpointOverrides: pulumi.decodeOptionalInput(
        map['privateEndpointOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride
              .fromMap,
        ),
      ),
    );
  }
}
