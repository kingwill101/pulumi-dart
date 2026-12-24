// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_discovery_configuration_authorizer_configuration.dart';

class const RegistryDiscoveryConfiguration({
  /// Authorizer configuration for the registry. Required when `authorizerType` is `CUSTOM_JWT`. See below.
  final pulumi.Input<RegistryDiscoveryConfigurationAuthorizerConfiguration?>?
  authorizerConfiguration,

  /// Type of authorizer that controls how consumers access the registry's search and MCP invoke operations. Valid values: `AWS_IAM`, `CUSTOM_JWT`.
  required final pulumi.Input<String> authorizerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryDiscoveryConfigurationAuthorizerConfiguration,
            Map<String, dynamic>
          >(authorizerConfiguration, (value) => value.toMap()),
      'authorizerType': authorizerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizerConfiguration: pulumi.decodeOptionalObjectInput(
        map['authorizerConfiguration'],
        RegistryDiscoveryConfigurationAuthorizerConfiguration.fromMap,
      ),
      authorizerType: pulumi.decodeInput(
        map['authorizerType'],
        pulumi.decodeString,
      ),
    );
  }
}
