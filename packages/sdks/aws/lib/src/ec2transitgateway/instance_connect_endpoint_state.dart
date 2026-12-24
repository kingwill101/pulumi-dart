// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_connect_endpoint_timeouts.dart';

/// Input properties used for looking up and filtering InstanceConnectEndpoint resources.
class const InstanceConnectEndpointState({
  /// ARN of the EC2 Instance Connect Endpoint.
  final pulumi.Input<String?>? arn,

  /// The Availability Zone of the EC2 Instance Connect Endpoint.
  final pulumi.Input<String?>? availabilityZone,

  /// The DNS name of the EC2 Instance Connect Endpoint.
  final pulumi.Input<String?>? dnsName,

  /// The DNS name of the EC2 Instance Connect FIPS Endpoint.
  final pulumi.Input<String?>? fipsDnsName,

  /// IP address type of the endpoint. Valid values are `ipv4`, `ipv6`, and `dualstack`. The default value is determined by the IP address type of the subnet. See the [AWS documentation](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateInstanceConnectEndpoint.html) for more details.
  final pulumi.Input<String?>? ipAddressType,

  /// The IDs of the ENIs that Amazon EC2 automatically created when creating the EC2 Instance Connect Endpoint.
  final pulumi.Input<List<String>?>? networkInterfaceIds,

  /// The ID of the AWS account that created the EC2 Instance Connect Endpoint.
  final pulumi.Input<String?>? ownerId,

  /// Indicates whether your client's IP address is preserved as the source. Default: `true`.
  final pulumi.Input<bool?>? preserveClientIp,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// One or more security groups to associate with the endpoint. If you don't specify a security group, the default security group for the VPC will be associated with the endpoint.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// The ID of the subnet in which to create the EC2 Instance Connect Endpoint.
  final pulumi.Input<String?>? subnetId,

  /// Map of tags to assign to this resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<InstanceConnectEndpointTimeouts?>? timeouts,

  /// The ID of the VPC in which the EC2 Instance Connect Endpoint was created.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'dnsName': ?dnsName,
      'fipsDnsName': ?fipsDnsName,
      'ipAddressType': ?ipAddressType,
      'networkInterfaceIds': ?networkInterfaceIds,
      'ownerId': ?ownerId,
      'preserveClientIp': ?preserveClientIp,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceConnectEndpointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      fipsDnsName: pulumi.decodeOptionalInput(
        map['fipsDnsName'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      networkInterfaceIds: pulumi.decodeOptionalInput(
        map['networkInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      preserveClientIp: pulumi.decodeOptionalInput(
        map['preserveClientIp'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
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
        InstanceConnectEndpointTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
