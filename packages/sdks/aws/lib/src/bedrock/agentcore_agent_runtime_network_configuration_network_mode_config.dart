// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreAgentRuntimeNetworkConfigurationNetworkModeConfig({
  /// Whether a service-managed Amazon S3 gateway endpoint is provisioned in the VPC for the agent runtime. This value is managed by the service. Agent runtimes created on or after the May 5, 2026 rollout do not include a service-managed Amazon S3 gateway.
  final pulumi.Input<bool?>? requireServiceS3Endpoint,

  /// Security groups associated with the VPC configuration.
  required final pulumi.Input<List<String>> securityGroups,

  /// Subnets associated with the VPC configuration.
  required final pulumi.Input<List<String>> subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requireServiceS3Endpoint': ?requireServiceS3Endpoint,
      'securityGroups': securityGroups,
      'subnets': subnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requireServiceS3Endpoint: pulumi.decodeOptionalInput(
        map['requireServiceS3Endpoint'],
        pulumi.decodeBool,
      ),
      securityGroups: pulumi.decodeInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
