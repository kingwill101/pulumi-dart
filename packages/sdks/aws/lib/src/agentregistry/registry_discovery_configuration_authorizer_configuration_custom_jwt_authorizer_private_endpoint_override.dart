// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override_private_endpoint.dart';

class const RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride({
  /// Domain name to which this private endpoint override applies.
  required final pulumi.Input<String> domain,

  /// Private endpoint used to reach the specified domain. See above.
  required final pulumi.Input<
    RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpoint
  >
  privateEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'privateEndpoint':
          pulumi.Input.mapInputValue<
            RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeObjectInput(
        map['privateEndpoint'],
        RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpoint
            .fromMap,
      ),
    );
  }
}
