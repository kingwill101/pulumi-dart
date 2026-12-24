// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_connection_timeouts.dart';

/// Input properties used for looking up and filtering VpcConnection resources.
class const VpcConnectionState({
  /// ARN of the VPC connection.
  final pulumi.Input<String?>? arn,

  /// Availability status of the VPC connection. Valid values are `AVAILABLE`, `UNAVAILABLE` or `PARTIALLY_AVAILABLE`.
  final pulumi.Input<String?>? availabilityStatus,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// List of IP addresses of DNS resolver endpoints for the VPC connection.
  final pulumi.Input<List<String>?>? dnsResolvers,

  /// Display name for the VPC connection.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM role to associate with the VPC connection.
  final pulumi.Input<String?>? roleArn,

  /// List of security group IDs for the VPC connection.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// List of subnet IDs for the VPC connection.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<VpcConnectionTimeouts?>? timeouts,

  /// ID of the VPC connection.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? vpcConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityStatus': ?availabilityStatus,
      'awsAccountId': ?awsAccountId,
      'dnsResolvers': ?dnsResolvers,
      'name': ?name,
      'region': ?region,
      'roleArn': ?roleArn,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VpcConnectionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcConnectionId': ?vpcConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityStatus: pulumi.decodeOptionalInput(
        map['availabilityStatus'],
        pulumi.decodeString,
      ),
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
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        VpcConnectionTimeouts.fromMap,
      ),
      vpcConnectionId: pulumi.decodeOptionalInput(
        map['vpcConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
