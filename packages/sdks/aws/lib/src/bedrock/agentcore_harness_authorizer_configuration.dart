// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_authorizer_configuration_custom_jwt_authorizer.dart';

class const AgentcoreHarnessAuthorizerConfiguration({
  /// JWT-based authorization configuration block. See `customJwtAuthorizer` Block below.
  final pulumi.Input<
    AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizer?
  >?
  customJwtAuthorizer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customJwtAuthorizer':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizer,
            Map<String, dynamic>
          >(customJwtAuthorizer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customJwtAuthorizer: pulumi.decodeOptionalObjectInput(
        map['customJwtAuthorizer'],
        AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizer.fromMap,
      ),
    );
  }
}
