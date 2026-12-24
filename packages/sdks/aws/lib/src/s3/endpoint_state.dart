// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_network_interface.dart';

/// Input properties used for looking up and filtering Endpoint resources.
class const EndpointState({
  /// Type of access for the network connectivity. Valid values are `Private` or `CustomerOwnedIp`.
  final pulumi.Input<String?>? accessType,

  /// ARN of the endpoint.
  final pulumi.Input<String?>? arn,

  /// VPC CIDR block of the endpoint.
  final pulumi.Input<String?>? cidrBlock,

  /// UTC creation time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? creationTime,

  /// ID of a Customer Owned IP Pool. For more on customer owned IP addresses see the [User Guide](https://docs.aws.amazon.com/outposts/latest/userguide/local-rack.html#local-gateway-subnet).
  final pulumi.Input<String?>? customerOwnedIpv4Pool,

  /// Set of nested attributes for associated Elastic Network Interfaces (ENIs).
  final pulumi.Input<List<EndpointNetworkInterface>?>? networkInterfaces,

  /// Identifier of the Outpost to contain this endpoint.
  final pulumi.Input<String?>? outpostId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the EC2 Security Group.
  final pulumi.Input<String?>? securityGroupId,

  /// Identifier of the EC2 Subnet.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType': ?accessType,
      'arn': ?arn,
      'cidrBlock': ?cidrBlock,
      'creationTime': ?creationTime,
      'customerOwnedIpv4Pool': ?customerOwnedIpv4Pool,
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outpostId': ?outpostId,
      'region': ?region,
      'securityGroupId': ?securityGroupId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeOptionalInput(
        map['accessType'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      customerOwnedIpv4Pool: pulumi.decodeOptionalInput(
        map['customerOwnedIpv4Pool'],
        pulumi.decodeString,
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, EndpointNetworkInterface.fromMap),
      ),
      outpostId: pulumi.decodeOptionalInput(
        map['outpostId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupId: pulumi.decodeOptionalInput(
        map['securityGroupId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
