// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_discovery_configuration_authorizer_configuration_custom_jwt_authorizer.dart';

class const RegistryDiscoveryConfigurationAuthorizerConfiguration({
  /// Configuration for a custom JWT authorizer.
  final pulumi.Input<
    RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizer?
  >?
  customJwtAuthorizer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customJwtAuthorizer':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizer,
            Map<String, dynamic>
          >(customJwtAuthorizer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customJwtAuthorizer: pulumi.decodeOptionalObjectInput(
        map['customJwtAuthorizer'],
        RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizer
            .fromMap,
      ),
    );
  }
}
