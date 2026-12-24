// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_access_vpc_endpoint.dart';

/// Input properties used for looking up and filtering EndpointAccess resources.
class const EndpointAccessState({
  /// The DNS address of the VPC endpoint.
  final pulumi.Input<String?>? address,

  /// ARN of the Redshift Serverless Endpoint Access.
  final pulumi.Input<String?>? arn,

  /// The name of the endpoint.
  final pulumi.Input<String?>? endpointName,

  /// The owner Amazon Web Services account for the Amazon Redshift Serverless workgroup.
  final pulumi.Input<String?>? ownerAccount,

  /// The port that Amazon Redshift Serverless listens on.
  final pulumi.Input<int?>? port,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// An array of VPC subnet IDs to associate with the endpoint.
  final pulumi.Input<List<String>?>? subnetIds,

  /// The VPC endpoint or the Redshift Serverless workgroup. See `VPC Endpoint` below.
  final pulumi.Input<List<EndpointAccessVpcEndpoint>?>? vpcEndpoints,

  /// An array of security group IDs to associate with the workgroup.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,

  /// The name of the workgroup.
  final pulumi.Input<String?>? workgroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'arn': ?arn,
      'endpointName': ?endpointName,
      'ownerAccount': ?ownerAccount,
      'port': ?port,
      'region': ?region,
      'subnetIds': ?subnetIds,
      'vpcEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointAccessVpcEndpoint>,
            List<Map<String, dynamic>>
          >(
            vpcEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointAccessVpcEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
      'workgroupName': ?workgroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      ownerAccount: pulumi.decodeOptionalInput(
        map['ownerAccount'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcEndpoints: pulumi.decodeOptionalInput(
        map['vpcEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, EndpointAccessVpcEndpoint.fromMap),
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workgroupName: pulumi.decodeOptionalInput(
        map['workgroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
