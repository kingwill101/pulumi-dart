// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Agent resources.
class const AgentState({
  /// DataSync Agent activation key during resource creation. Conflicts with `ipAddress`. If an `ipAddress` is provided instead, the provider will retrieve the `activationKey` as part of the resource creation.
  final pulumi.Input<String?>? activationKey,

  /// ARN of the DataSync Agent.
  final pulumi.Input<String?>? arn,

  /// DataSync Agent IP address to retrieve activation key during resource creation. Conflicts with `activationKey`. DataSync Agent must be accessible on port 80 from where the provider is running.
  final pulumi.Input<String?>? ipAddress,

  /// Name of the DataSync Agent.
  final pulumi.Input<String?>? name,

  /// The IP address of the VPC endpoint the agent should connect to when retrieving an activation key during resource creation. Conflicts with `activationKey`.
  final pulumi.Input<String?>? privateLinkEndpoint,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ARNs of the security groups used to protect your data transfer task subnets.
  final pulumi.Input<List<String>?>? securityGroupArns,

  /// ARNs of the subnets in which DataSync will create elastic network interfaces for each data transfer task.
  final pulumi.Input<List<String>?>? subnetArns,

  /// Key-value pairs of resource tags to assign to the DataSync Agent. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the VPC endpoint that the agent has access to.
  final pulumi.Input<String?>? vpcEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationKey': ?activationKey,
      'arn': ?arn,
      'ipAddress': ?ipAddress,
      'name': ?name,
      'privateLinkEndpoint': ?privateLinkEndpoint,
      'region': ?region,
      'securityGroupArns': ?securityGroupArns,
      'subnetArns': ?subnetArns,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcEndpointId': ?vpcEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationKey: pulumi.decodeOptionalInput(
        map['activationKey'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateLinkEndpoint: pulumi.decodeOptionalInput(
        map['privateLinkEndpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupArns: pulumi.decodeOptionalInput(
        map['securityGroupArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetArns: pulumi.decodeOptionalInput(
        map['subnetArns'],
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
      vpcEndpointId: pulumi.decodeOptionalInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
