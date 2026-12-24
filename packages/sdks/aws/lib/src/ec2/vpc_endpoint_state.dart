// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_endpoint_dns_entry.dart';
import 'vpc_endpoint_dns_options.dart';
import 'vpc_endpoint_subnet_configuration.dart';

/// Input properties used for looking up and filtering VpcEndpoint resources.
class const VpcEndpointState({
  /// ARN of the VPC endpoint.
  final pulumi.Input<String?>? arn,

  /// Whether to accept the VPC endpoint (the VPC endpoint and service need to be in the same AWS account).
  final pulumi.Input<bool?>? autoAccept,

  /// List of CIDR blocks for the exposed AWS service. Applicable for endpoints of type `Gateway`.
  final pulumi.Input<List<String>?>? cidrBlocks,

  /// DNS entries for the VPC Endpoint. Applicable for endpoints of type `Interface`. See `dnsEntry` below.
  final pulumi.Input<List<VpcEndpointDnsEntry>?>? dnsEntries,

  /// DNS options for the endpoint. See `dnsOptions` below.
  final pulumi.Input<VpcEndpointDnsOptions?>? dnsOptions,

  /// IP address type for the endpoint. Valid values are `ipv4`, `dualstack`, and `ipv6`.
  final pulumi.Input<String?>? ipAddressType,

  /// One or more network interfaces for the VPC Endpoint. Applicable for endpoints of type `Interface`.
  final pulumi.Input<List<String>?>? networkInterfaceIds,

  /// ID of the AWS account that owns the VPC endpoint.
  final pulumi.Input<String?>? ownerId,

  /// Policy to attach to the endpoint that controls access to the service. This is a JSON formatted string. Defaults to full access. All `Gateway` and some `Interface` endpoints support policies - see the [relevant AWS documentation](https://docs.aws.amazon.com/vpc/latest/userguide/vpc-endpoints-access.html) for more details. For more information about building AWS IAM policy documents with Pulumi, see the AWS IAM Policy Document Guide.
  final pulumi.Input<String?>? policy,

  /// Prefix list ID of the exposed AWS service. Applicable for endpoints of type `Gateway`.
  final pulumi.Input<String?>? prefixListId,

  /// Whether to associate a private hosted zone with the specified VPC. Available for AWS services and AWS Marketplace partner services only. Applicable for endpoints of type `Interface`. Most users will want this enabled to allow services within the VPC to automatically use the endpoint. Defaults to `false`. If `vpcEndpointType` is anything other than `Interface`, changing this value forces a new resource to be created.
  final pulumi.Input<bool?>? privateDnsEnabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether or not the VPC Endpoint is being managed by its service - `true` or `false`.
  final pulumi.Input<bool?>? requesterManaged,

  /// ARN of a Resource Configuration to connect this VPC Endpoint to. Exactly one of `resourceConfigurationArn`, `serviceName` or `serviceNetworkArn` is required. Applicable for endpoints of type `Resource` and `Tunnel`. For `Tunnel` endpoints, the resource configuration must be of type `CIDR`.
  final pulumi.Input<String?>? resourceConfigurationArn,

  /// One or more route table IDs. Applicable for endpoints of type `Gateway`.
  final pulumi.Input<List<String>?>? routeTableIds,

  /// ID of one or more security groups to associate with the network interface. Applicable for endpoints of type `Interface`, `Resource`, `ServiceNetwork`, and `Tunnel`. If no security groups are specified, the VPC's [default security group](https://docs.aws.amazon.com/vpc/latest/userguide/VPC_SecurityGroups.html#DefaultSecurityGroup) is associated with the endpoint.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Service name. For AWS services the service name is usually in the form `com.amazonaws.&lt;region&gt;.&lt;service&gt;` (the SageMaker AI Notebook service is an exception to this rule, the service name is in the form `aws.sagemaker.&lt;region&gt;.notebook`). Exactly one of `resourceConfigurationArn`, `serviceName` or `serviceNetworkArn` is required.
  final pulumi.Input<String?>? serviceName,

  /// ARN of a Service Network to connect this VPC Endpoint to. Exactly one of `resourceConfigurationArn`, `serviceName` or `serviceNetworkArn` is required.
  final pulumi.Input<String?>? serviceNetworkArn,

  /// AWS region of the VPC Endpoint Service. If specified, the VPC endpoint will connect to the service in the provided region. Applicable for endpoints of type `Interface`.
  final pulumi.Input<String?>? serviceRegion,

  /// State of the VPC endpoint.
  final pulumi.Input<String?>? state,

  /// Subnet configuration for the endpoint, used to select specific IPv4 and/or IPv6 addresses to the endpoint. See subnetConfiguration below.
  final pulumi.Input<List<VpcEndpointSubnetConfiguration>?>?
  subnetConfigurations,

  /// ID of one or more subnets in which to create a network interface for the endpoint. Applicable for endpoints of type `GatewayLoadBalancer`, `Interface`, `Resource`, `ServiceNetwork`, and `Tunnel`. Interface type endpoints cannot function without being assigned to a subnet. For `Tunnel` endpoints, the subnets must be in the Availability Zones of the resource gateway associated with the resource configuration.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// VPC endpoint type, `Gateway`, `GatewayLoadBalancer`, `Interface`, `Resource`, `ServiceNetwork` or `Tunnel`. Defaults to `Gateway`.
  final pulumi.Input<String?>? vpcEndpointType,

  /// ID of the VPC in which the endpoint will be used.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoAccept': ?autoAccept,
      'cidrBlocks': ?cidrBlocks,
      'dnsEntries':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcEndpointDnsEntry>,
            List<Map<String, dynamic>>
          >(
            dnsEntries,
            (value) =>
                pulumi.Input.encodeList<
                  VpcEndpointDnsEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsOptions':
          ?pulumi.Input.mapOptionalInputValue<
            VpcEndpointDnsOptions,
            Map<String, dynamic>
          >(dnsOptions, (value) => value.toMap()),
      'ipAddressType': ?ipAddressType,
      'networkInterfaceIds': ?networkInterfaceIds,
      'ownerId': ?ownerId,
      'policy': ?policy,
      'prefixListId': ?prefixListId,
      'privateDnsEnabled': ?privateDnsEnabled,
      'region': ?region,
      'requesterManaged': ?requesterManaged,
      'resourceConfigurationArn': ?resourceConfigurationArn,
      'routeTableIds': ?routeTableIds,
      'securityGroupIds': ?securityGroupIds,
      'serviceName': ?serviceName,
      'serviceNetworkArn': ?serviceNetworkArn,
      'serviceRegion': ?serviceRegion,
      'state': ?state,
      'subnetConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcEndpointSubnetConfiguration>,
            List<Map<String, dynamic>>
          >(
            subnetConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VpcEndpointSubnetConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcEndpointType': ?vpcEndpointType,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoAccept: pulumi.decodeOptionalInput(
        map['autoAccept'],
        pulumi.decodeBool,
      ),
      cidrBlocks: pulumi.decodeOptionalInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsEntries: pulumi.decodeOptionalInput(
        map['dnsEntries'],
        (value) => pulumi.decodeObjectList(value, VpcEndpointDnsEntry.fromMap),
      ),
      dnsOptions: pulumi.decodeOptionalObjectInput(
        map['dnsOptions'],
        VpcEndpointDnsOptions.fromMap,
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
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      prefixListId: pulumi.decodeOptionalInput(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      privateDnsEnabled: pulumi.decodeOptionalInput(
        map['privateDnsEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requesterManaged: pulumi.decodeOptionalInput(
        map['requesterManaged'],
        pulumi.decodeBool,
      ),
      resourceConfigurationArn: pulumi.decodeOptionalInput(
        map['resourceConfigurationArn'],
        pulumi.decodeString,
      ),
      routeTableIds: pulumi.decodeOptionalInput(
        map['routeTableIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceNetworkArn: pulumi.decodeOptionalInput(
        map['serviceNetworkArn'],
        pulumi.decodeString,
      ),
      serviceRegion: pulumi.decodeOptionalInput(
        map['serviceRegion'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subnetConfigurations: pulumi.decodeOptionalInput(
        map['subnetConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VpcEndpointSubnetConfiguration.fromMap,
        ),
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
      vpcEndpointType: pulumi.decodeOptionalInput(
        map['vpcEndpointType'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
