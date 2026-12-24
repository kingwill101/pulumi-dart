// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_custom_claim.dart';
import 'registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_private_endpoint.dart';
import 'registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override.dart';

class const RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizer({
  /// Audience values accepted during JWT validation. A token is rejected if none of its audience claims match.
  final pulumi.Input<List<String>?>? allowedAudiences,

  /// Client identifiers accepted during JWT validation. A token is rejected if it was not issued to one of these clients.
  final pulumi.Input<List<String>?>? allowedClients,

  /// Scopes accepted during JWT validation. A token is rejected if it does not carry one of these scopes.
  final pulumi.Input<List<String>?>? allowedScopes,

  /// Custom claims for additional JWT validation beyond standard OIDC claims. See below.
  final pulumi.Input<
    List<
      RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim
    >?
  >?
  customClaims,

  /// OpenID Connect discovery URL used to retrieve the identity provider's metadata and signing keys.
  required final pulumi.Input<String> discoveryUrl,

  /// Private endpoint used to reach the identity provider's discovery URL over a private network path. See below.
  final pulumi.Input<
    RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint?
  >?
  privateEndpoint,

  /// Per-domain private endpoint overrides that route specific identity provider domains through distinct private endpoints. See below.
  final pulumi.Input<
    List<
      RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride
    >?
  >?
  privateEndpointOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAudiences': ?allowedAudiences,
      'allowedClients': ?allowedClients,
      'allowedScopes': ?allowedScopes,
      'customClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim
            >,
            List<Map<String, dynamic>>
          >(
            customClaims,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'discoveryUrl': discoveryUrl,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateEndpointOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride
            >,
            List<Map<String, dynamic>>
          >(
            privateEndpointOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride,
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
      customClaims: pulumi.decodeOptionalInput(
        map['customClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaim
              .fromMap,
        ),
      ),
      discoveryUrl: pulumi.decodeInput(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpoint
            .fromMap,
      ),
      privateEndpointOverrides: pulumi.decodeOptionalInput(
        map['privateEndpointOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride
              .fromMap,
        ),
      ),
    );
  }
}
