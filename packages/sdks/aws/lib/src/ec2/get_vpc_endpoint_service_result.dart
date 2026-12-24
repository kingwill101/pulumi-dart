// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_endpoint_service_filter.dart';

/// Result data returned by getVpcEndpointService.
class const GetVpcEndpointServiceResult({
  /// Whether or not VPC endpoint connection requests to the service must be accepted by the service owner - `true` or `false`.
  final bool? acceptanceRequired,

  /// ARN of the VPC endpoint service.
  final String? arn,

  /// Availability Zones in which the service is available. Not available for endpoint services in other regions.
  final List<String>? availabilityZones,

  /// DNS names for the service.
  final List<String>? baseEndpointDnsNames,
  final List<GetVpcEndpointServiceFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Whether or not the service manages its VPC endpoints - `true` or `false`.
  final bool? managesVpcEndpoints,

  /// AWS account ID of the service owner or `amazon`.
  final String? owner,

  /// Private DNS name for the service.
  final String? privateDnsName,

  /// Private DNS names assigned to the VPC endpoint service.
  final List<String>? privateDnsNames,

  /// (**Deprecated**) Region of the endpoint service. Use `serviceRegion` instead.
  final String? region,
  final String? service,

  /// ID of the endpoint service.
  final String? serviceId,
  final String? serviceName,

  /// Region of the endpoint service.
  final String? serviceRegion,
  final List<String>? serviceRegions,
  final String? serviceType,

  /// Supported IP address types.
  final List<String>? supportedIpAddressTypes,
  final Map<String, String>? tags,

  /// Whether or not the service supports endpoint policies - `true` or `false`.
  final bool? vpcEndpointPolicySupported,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptanceRequired': ?acceptanceRequired,
      'arn': ?arn,
      'availabilityZones': ?availabilityZones,
      'baseEndpointDnsNames': ?baseEndpointDnsNames,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcEndpointServiceFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'managesVpcEndpoints': ?managesVpcEndpoints,
      'owner': ?owner,
      'privateDnsName': ?privateDnsName,
      'privateDnsNames': ?privateDnsNames,
      'region': ?region,
      'service': ?service,
      'serviceId': ?serviceId,
      'serviceName': ?serviceName,
      'serviceRegion': ?serviceRegion,
      'serviceRegions': ?serviceRegions,
      'serviceType': ?serviceType,
      'supportedIpAddressTypes': ?supportedIpAddressTypes,
      'tags': ?tags,
      'vpcEndpointPolicySupported': ?vpcEndpointPolicySupported,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptanceRequired: pulumi.decodeOptional(
        map['acceptanceRequired'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      baseEndpointDnsNames: pulumi.decodeOptional(
        map['baseEndpointDnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcEndpointServiceFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managesVpcEndpoints: pulumi.decodeOptional(
        map['managesVpcEndpoints'],
        pulumi.decodeBool,
      ),
      owner: pulumi.decodeOptional(map['owner'], pulumi.decodeString),
      privateDnsName: pulumi.decodeOptional(
        map['privateDnsName'],
        pulumi.decodeString,
      ),
      privateDnsNames: pulumi.decodeOptional(
        map['privateDnsNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      service: pulumi.decodeOptional(map['service'], pulumi.decodeString),
      serviceId: pulumi.decodeOptional(map['serviceId'], pulumi.decodeString),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceRegion: pulumi.decodeOptional(
        map['serviceRegion'],
        pulumi.decodeString,
      ),
      serviceRegions: pulumi.decodeOptional(
        map['serviceRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceType: pulumi.decodeOptional(
        map['serviceType'],
        pulumi.decodeString,
      ),
      supportedIpAddressTypes: pulumi.decodeOptional(
        map['supportedIpAddressTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcEndpointPolicySupported: pulumi.decodeOptional(
        map['vpcEndpointPolicySupported'],
        pulumi.decodeBool,
      ),
    );
  }
}
