// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfigurationNetworkModeConfig({
  /// Whether an S3 endpoint is required for the service in the VPC.
  required final pulumi.Input<bool> requireServiceS3Endpoint,

  /// Security groups for the VPC.
  required final pulumi.Input<List<String>> securityGroups,

  /// Subnets for the VPC.
  required final pulumi.Input<List<String>> subnets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requireServiceS3Endpoint': requireServiceS3Endpoint,
      'securityGroups': securityGroups,
      'subnets': subnets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requireServiceS3Endpoint: pulumi.decodeInput(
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
