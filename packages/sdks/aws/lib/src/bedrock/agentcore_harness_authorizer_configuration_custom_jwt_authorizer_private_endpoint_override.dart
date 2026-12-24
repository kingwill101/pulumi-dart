// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_authorizer_configuration_custom_jwt_authorizer_private_endpoint_override_private_endpoint.dart';

class const AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverride({
  /// Domain the override applies to.
  required final pulumi.Input<String> domain,

  /// Private endpoint configuration. See `privateEndpoint` Block below.
  required final pulumi.Input<
    AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpoint
  >
  privateEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'privateEndpoint':
          pulumi.Input.mapInputValue<
            AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeObjectInput(
        map['privateEndpoint'],
        AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerPrivateEndpointOverridePrivateEndpoint
            .fromMap,
      ),
    );
  }
}
