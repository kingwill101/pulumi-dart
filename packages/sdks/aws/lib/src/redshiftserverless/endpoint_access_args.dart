// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshiftserverless_endpoint_access_endpoint_access_args_doc}
/// The set of arguments for EndpointAccess.
/// {@endtemplate}
/// {@macro pulumi_redshiftserverless_endpoint_access_endpoint_access_args_doc}
class const EndpointAccessArgs({
  /// The name of the endpoint.
  required final pulumi.Input<String> endpointName,

  /// The owner Amazon Web Services account for the Amazon Redshift Serverless workgroup.
  final pulumi.Input<String?>? ownerAccount,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// An array of VPC subnet IDs to associate with the endpoint.
  required final pulumi.Input<List<String>> subnetIds,

  /// An array of security group IDs to associate with the workgroup.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,

  /// The name of the workgroup.
  required final pulumi.Input<String> workgroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': endpointName,
      'ownerAccount': ?ownerAccount,
      'region': ?region,
      'subnetIds': subnetIds,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
      'workgroupName': workgroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      ownerAccount: pulumi.decodeOptionalInput(
        map['ownerAccount'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workgroupName: pulumi.decodeInput(
        map['workgroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
