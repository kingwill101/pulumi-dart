// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_registry_discovery_configuration_authorizer_configuration.dart';

class const GetRegistryDiscoveryConfiguration({
  /// Authorizer configuration for the registry. Present when `authorizerType` is `CUSTOM_JWT`. See below.
  required final pulumi.Input<
    List<GetRegistryDiscoveryConfigurationAuthorizerConfiguration>
  >
  authorizerConfigurations,

  /// Type of authorizer that controls how consumers access the registry's search and MCP invoke operations. Valid values: `AWS_IAM`, `CUSTOM_JWT`.
  required final pulumi.Input<String> authorizerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerConfigurations':
          pulumi.Input.mapInputValue<
            List<GetRegistryDiscoveryConfigurationAuthorizerConfiguration>,
            List<Map<String, dynamic>>
          >(
            authorizerConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegistryDiscoveryConfigurationAuthorizerConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authorizerType': authorizerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizerConfigurations: pulumi.decodeInput(
        map['authorizerConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryDiscoveryConfigurationAuthorizerConfiguration.fromMap,
        ),
      ),
      authorizerType: pulumi.decodeInput(
        map['authorizerType'],
        pulumi.decodeString,
      ),
    );
  }
}
