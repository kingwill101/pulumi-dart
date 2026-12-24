// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_endpoint_service_vpc_endpoint_service_args_doc}
/// The set of arguments for VpcEndpointService.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_endpoint_service_vpc_endpoint_service_args_doc}
class const VpcEndpointServiceArgs({
  /// Whether or not VPC endpoint connection requests to the service must be accepted by the service owner - `true` or `false`.
  required final pulumi.Input<bool> acceptanceRequired,

  /// ARNs of one or more principals allowed to discover the endpoint service.
  final pulumi.Input<List<String>?>? allowedPrincipals,

  /// ARNs of one or more Gateway Load Balancers for the endpoint service.
  final pulumi.Input<List<String>?>? gatewayLoadBalancerArns,

  /// ARNs of one or more Network Load Balancers for the endpoint service.
  final pulumi.Input<List<String>?>? networkLoadBalancerArns,

  /// Private DNS name for the service.
  final pulumi.Input<String?>? privateDnsName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Supported IP address types. The possible values are `ipv4` and `ipv6`.
  final pulumi.Input<List<String>?>? supportedIpAddressTypes,

  /// Set of regions from which service consumers can access the service.
  final pulumi.Input<List<String>?>? supportedRegions,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptanceRequired': acceptanceRequired,
      'allowedPrincipals': ?allowedPrincipals,
      'gatewayLoadBalancerArns': ?gatewayLoadBalancerArns,
      'networkLoadBalancerArns': ?networkLoadBalancerArns,
      'privateDnsName': ?privateDnsName,
      'region': ?region,
      'supportedIpAddressTypes': ?supportedIpAddressTypes,
      'supportedRegions': ?supportedRegions,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptanceRequired: pulumi.decodeInput(
        map['acceptanceRequired'],
        pulumi.decodeBool,
      ),
      allowedPrincipals: pulumi.decodeOptionalInput(
        map['allowedPrincipals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gatewayLoadBalancerArns: pulumi.decodeOptionalInput(
        map['gatewayLoadBalancerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkLoadBalancerArns: pulumi.decodeOptionalInput(
        map['networkLoadBalancerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateDnsName: pulumi.decodeOptionalInput(
        map['privateDnsName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      supportedIpAddressTypes: pulumi.decodeOptionalInput(
        map['supportedIpAddressTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedRegions: pulumi.decodeOptionalInput(
        map['supportedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
