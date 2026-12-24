// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_custom_claim.dart';
import 'get_registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_private_endpoint.dart';
import 'get_registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override.dart';

class const GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizer({
  /// Audience values accepted during JWT validation.
  required final pulumi.Input<List<String>> allowedAudiences,

  /// Client identifiers accepted during JWT validation.
  required final pulumi.Input<List<String>> allowedClients,

  /// Scopes accepted during JWT validation.
  required final pulumi.Input<List<String>> allowedScopes,

  /// Custom claims for additional JWT validation beyond standard OIDC claims. See below.
  required final pulumi.Input<
    List<
      GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim
    >
  >
  customClaims,

  /// OpenID Connect discovery URL used to retrieve the identity provider's metadata and signing keys.
  required final pulumi.Input<String> discoveryUrl,

  /// Per-domain private endpoint overrides that route specific identity provider domains through distinct private endpoints. See below.
  required final pulumi.Input<
    List<
      GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride
    >
  >
  privateEndpointOverrides,

  /// Private endpoint used to reach the specified domain. See above.
  required final pulumi.Input<
    List<
      GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint
    >
  >
  privateEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAudiences': allowedAudiences,
      'allowedClients': allowedClients,
      'allowedScopes': allowedScopes,
      'customClaims':
          pulumi.Input.mapInputValue<
            List<
              GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim
            >,
            List<Map<String, dynamic>>
          >(
            customClaims,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discoveryUrl': discoveryUrl,
      'privateEndpointOverrides':
          pulumi.Input.mapInputValue<
            List<
              GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride
            >,
            List<Map<String, dynamic>>
          >(
            privateEndpointOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateEndpoints':
          pulumi.Input.mapInputValue<
            List<
              GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint
            >,
            List<Map<String, dynamic>>
          >(
            privateEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAudiences: pulumi.decodeInput(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedClients: pulumi.decodeInput(
        map['allowedClients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedScopes: pulumi.decodeInput(
        map['allowedScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customClaims: pulumi.decodeInput(
        map['customClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim
              .fromMap,
        ),
      ),
      discoveryUrl: pulumi.decodeInput(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
      privateEndpointOverrides: pulumi.decodeInput(
        map['privateEndpointOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride
              .fromMap,
        ),
      ),
      privateEndpoints: pulumi.decodeInput(
        map['privateEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint
              .fromMap,
        ),
      ),
    );
  }
}
