// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_endpoint_service_private_dns_name_configuration.dart';

/// Input properties used for looking up and filtering VpcEndpointService resources.
class const VpcEndpointServiceState({
  /// Whether or not VPC endpoint connection requests to the service must be accepted by the service owner - `true` or `false`.
  final pulumi.Input<bool?>? acceptanceRequired,

  /// ARNs of one or more principals allowed to discover the endpoint service.
  final pulumi.Input<List<String>?>? allowedPrincipals,

  /// ARN of the VPC endpoint service.
  final pulumi.Input<String?>? arn,

  /// Set of Availability Zones in which the service is available.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// Set of DNS names for the service.
  final pulumi.Input<List<String>?>? baseEndpointDnsNames,

  /// ARNs of one or more Gateway Load Balancers for the endpoint service.
  final pulumi.Input<List<String>?>? gatewayLoadBalancerArns,

  /// Whether or not the service manages its VPC endpoints - `true` or `false`.
  final pulumi.Input<bool?>? managesVpcEndpoints,

  /// ARNs of one or more Network Load Balancers for the endpoint service.
  final pulumi.Input<List<String>?>? networkLoadBalancerArns,

  /// Private DNS name for the service.
  final pulumi.Input<String?>? privateDnsName,

  /// List of objects containing information about the endpoint service private DNS name configuration.
  final pulumi.Input<List<VpcEndpointServicePrivateDnsNameConfiguration>?>?
  privateDnsNameConfigurations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Service name.
  final pulumi.Input<String?>? serviceName,

  /// Service type, `Gateway` or `Interface`.
  final pulumi.Input<String?>? serviceType,

  /// State of the VPC endpoint service.
  final pulumi.Input<String?>? state,

  /// Supported IP address types. The possible values are `ipv4` and `ipv6`.
  final pulumi.Input<List<String>?>? supportedIpAddressTypes,

  /// Set of regions from which service consumers can access the service.
  final pulumi.Input<List<String>?>? supportedRegions,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptanceRequired': ?acceptanceRequired,
      'allowedPrincipals': ?allowedPrincipals,
      'arn': ?arn,
      'availabilityZones': ?availabilityZones,
      'baseEndpointDnsNames': ?baseEndpointDnsNames,
      'gatewayLoadBalancerArns': ?gatewayLoadBalancerArns,
      'managesVpcEndpoints': ?managesVpcEndpoints,
      'networkLoadBalancerArns': ?networkLoadBalancerArns,
      'privateDnsName': ?privateDnsName,
      'privateDnsNameConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcEndpointServicePrivateDnsNameConfiguration>,
            List<Map<String, dynamic>>
          >(
            privateDnsNameConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VpcEndpointServicePrivateDnsNameConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'serviceName': ?serviceName,
      'serviceType': ?serviceType,
      'state': ?state,
      'supportedIpAddressTypes': ?supportedIpAddressTypes,
      'supportedRegions': ?supportedRegions,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptanceRequired: pulumi.decodeOptionalInput(
        map['acceptanceRequired'],
        pulumi.decodeBool,
      ),
      allowedPrincipals: pulumi.decodeOptionalInput(
        map['allowedPrincipals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      baseEndpointDnsNames: pulumi.decodeOptionalInput(
        map['baseEndpointDnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gatewayLoadBalancerArns: pulumi.decodeOptionalInput(
        map['gatewayLoadBalancerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      managesVpcEndpoints: pulumi.decodeOptionalInput(
        map['managesVpcEndpoints'],
        pulumi.decodeBool,
      ),
      networkLoadBalancerArns: pulumi.decodeOptionalInput(
        map['networkLoadBalancerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateDnsName: pulumi.decodeOptionalInput(
        map['privateDnsName'],
        pulumi.decodeString,
      ),
      privateDnsNameConfigurations: pulumi.decodeOptionalInput(
        map['privateDnsNameConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VpcEndpointServicePrivateDnsNameConfiguration.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceType: pulumi.decodeOptionalInput(
        map['serviceType'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
