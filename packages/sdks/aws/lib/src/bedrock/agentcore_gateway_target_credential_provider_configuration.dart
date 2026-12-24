// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_credential_provider_configuration_api_key.dart';
import 'agentcore_gateway_target_credential_provider_configuration_caller_iam_credentials.dart';
import 'agentcore_gateway_target_credential_provider_configuration_gateway_iam_role.dart';
import 'agentcore_gateway_target_credential_provider_configuration_oauth.dart';

class const AgentcoreGatewayTargetCredentialProviderConfiguration({
  /// API key-based authentication configuration. See `apiKey` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetCredentialProviderConfigurationApiKey?
  >?
  apiKey,

  /// Caller IAM credentials-based authentication configuration. See `callerIamCredentials` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetCredentialProviderConfigurationCallerIamCredentials?
  >?
  callerIamCredentials,

  /// Use the gateway's IAM role for authentication. See `gatewayIamRole` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetCredentialProviderConfigurationGatewayIamRole?
  >?
  gatewayIamRole,

  /// JWT passthrough-based authentication configuration. This is an empty configuration block.
  final pulumi.Input<Map<String, dynamic>?>? jwtPassthrough,

  /// OAuth-based authentication configuration. See `oauth` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetCredentialProviderConfigurationOauth?
  >?
  oauth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetCredentialProviderConfigurationApiKey,
            Map<String, dynamic>
          >(apiKey, (value) => value.toMap()),
      'callerIamCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetCredentialProviderConfigurationCallerIamCredentials,
            Map<String, dynamic>
          >(callerIamCredentials, (value) => value.toMap()),
      'gatewayIamRole':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetCredentialProviderConfigurationGatewayIamRole,
            Map<String, dynamic>
          >(gatewayIamRole, (value) => value.toMap()),
      'jwtPassthrough': ?jwtPassthrough,
      'oauth':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetCredentialProviderConfigurationOauth,
            Map<String, dynamic>
          >(oauth, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalObjectInput(
        map['apiKey'],
        AgentcoreGatewayTargetCredentialProviderConfigurationApiKey.fromMap,
      ),
      callerIamCredentials: pulumi.decodeOptionalObjectInput(
        map['callerIamCredentials'],
        AgentcoreGatewayTargetCredentialProviderConfigurationCallerIamCredentials
            .fromMap,
      ),
      gatewayIamRole: pulumi.decodeOptionalObjectInput(
        map['gatewayIamRole'],
        AgentcoreGatewayTargetCredentialProviderConfigurationGatewayIamRole
            .fromMap,
      ),
      jwtPassthrough: pulumi.decodeOptionalInput(
        map['jwtPassthrough'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      oauth: pulumi.decodeOptionalObjectInput(
        map['oauth'],
        AgentcoreGatewayTargetCredentialProviderConfigurationOauth.fromMap,
      ),
    );
  }
}
