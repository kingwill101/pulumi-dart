// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_registry_authorizer_configuration_custom_jwt_authorizer.dart';

class const AgentcoreRegistryAuthorizerConfiguration({
  /// JWT-based authorization configuration block. See `customJwtAuthorizer` below.
  final pulumi.Input<
    AgentcoreRegistryAuthorizerConfigurationCustomJwtAuthorizer?
  >?
  customJwtAuthorizer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customJwtAuthorizer':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreRegistryAuthorizerConfigurationCustomJwtAuthorizer,
            Map<String, dynamic>
          >(customJwtAuthorizer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customJwtAuthorizer: pulumi.decodeOptionalObjectInput(
        map['customJwtAuthorizer'],
        AgentcoreRegistryAuthorizerConfigurationCustomJwtAuthorizer.fromMap,
      ),
    );
  }
}
