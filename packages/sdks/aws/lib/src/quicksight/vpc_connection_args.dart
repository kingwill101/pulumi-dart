// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_connection_timeouts.dart';

/// {@template pulumi_quicksight_vpc_connection_vpc_connection_args_doc}
/// The set of arguments for VpcConnection.
/// {@endtemplate}
/// {@macro pulumi_quicksight_vpc_connection_vpc_connection_args_doc}
class const VpcConnectionArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// List of IP addresses of DNS resolver endpoints for the VPC connection.
  final pulumi.Input<List<String>?>? dnsResolvers,

  /// Display name for the VPC connection.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM role to associate with the VPC connection.
  required final pulumi.Input<String> roleArn,

  /// List of security group IDs for the VPC connection.
  required final pulumi.Input<List<String>> securityGroupIds,

  /// List of subnet IDs for the VPC connection.
  required final pulumi.Input<List<String>> subnetIds,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<VpcConnectionTimeouts?>? timeouts,

  /// ID of the VPC connection.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> vpcConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'dnsResolvers': ?dnsResolvers,
      'name': ?name,
      'region': ?region,
      'roleArn': roleArn,
      'securityGroupIds': securityGroupIds,
      'subnetIds': subnetIds,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VpcConnectionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcConnectionId': vpcConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      dnsResolvers: pulumi.decodeOptionalInput(
        map['dnsResolvers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        VpcConnectionTimeouts.fromMap,
      ),
      vpcConnectionId: pulumi.decodeInput(
        map['vpcConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
