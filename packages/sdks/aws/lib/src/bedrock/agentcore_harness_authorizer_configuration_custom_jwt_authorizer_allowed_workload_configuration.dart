// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_authorizer_configuration_custom_jwt_authorizer_allowed_workload_configuration_hosting_environment.dart';

class const AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerAllowedWorkloadConfiguration({
  /// Hosting environments allowed to use the authorizer. Between 1 and 10 entries. See `hostingEnvironment` Block below.
  final pulumi.Input<
    List<
      AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerAllowedWorkloadConfigurationHostingEnvironment
    >?
  >?
  hostingEnvironments,

  /// List of workload identity names allowed to use the authorizer. Between 1 and 10 entries.
  final pulumi.Input<List<String>?>? workloadIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostingEnvironments':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerAllowedWorkloadConfigurationHostingEnvironment
            >,
            List<Map<String, dynamic>>
          >(
            hostingEnvironments,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerAllowedWorkloadConfigurationHostingEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workloadIdentities': ?workloadIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostingEnvironments: pulumi.decodeOptionalInput(
        map['hostingEnvironments'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessAuthorizerConfigurationCustomJwtAuthorizerAllowedWorkloadConfigurationHostingEnvironment
              .fromMap,
        ),
      ),
      workloadIdentities: pulumi.decodeOptionalInput(
        map['workloadIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
