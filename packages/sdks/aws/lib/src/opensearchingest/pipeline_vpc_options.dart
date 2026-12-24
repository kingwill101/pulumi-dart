// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineVpcOptions({
  /// List of security groups associated with the VPC endpoint.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// List of subnet IDs associated with the VPC endpoint.
  required final pulumi.Input<List<String>> subnetIds,

  /// Whether you or Amazon OpenSearch Ingestion service create and manage the VPC endpoint configured for the pipeline. Valid values are `CUSTOMER` or `SERVICE`
  final pulumi.Input<String?>? vpcEndpointManagement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': subnetIds,
      'vpcEndpointManagement': ?vpcEndpointManagement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcEndpointManagement: pulumi.decodeOptionalInput(
        map['vpcEndpointManagement'],
        pulumi.decodeString,
      ),
    );
  }
}
