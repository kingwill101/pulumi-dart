// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'ip_tag_response.dart';
import 'nat_gateway_response.dart';
import 'public_ipprefix_sku_response.dart';
import 'referenced_public_ip_address_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getPublicIPPrefix.
class const GetPublicIPPrefixResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The customIpPrefix that this prefix is associated with.
  final SubResourceResponse? customIPPrefix,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The extended location of the public ip address.
  final ExtendedLocationResponse? extendedLocation,

  /// Resource ID.
  final String? id,

  /// The allocated Prefix.
  final String? ipPrefix,

  /// The list of tags associated with the public IP prefix.
  final List<IpTagResponse>? ipTags,

  /// The reference to load balancer frontend IP configuration associated with the public IP prefix.
  final SubResourceResponse? loadBalancerFrontendIpConfiguration,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// NatGateway of Public IP Prefix.
  final NatGatewayResponse? natGateway,

  /// The Length of the Public IP Prefix.
  final int? prefixLength,

  /// The provisioning state of the public IP prefix resource.
  final String? provisioningState,

  /// The public IP address version.
  final String? publicIPAddressVersion,

  /// The list of all referenced PublicIPAddresses.
  final List<ReferencedPublicIpAddressResponse>? publicIPAddresses,

  /// The resource GUID property of the public IP prefix resource.
  final String? resourceGuid,

  /// The public IP prefix SKU.
  final PublicIPPrefixSkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customIPPrefix': ?customIPPrefix?.toMap(),
      'etag': ?etag,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'ipPrefix': ?ipPrefix,
      'ipTags': ?switch (ipTags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<IpTagResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'loadBalancerFrontendIpConfiguration':
          ?loadBalancerFrontendIpConfiguration?.toMap(),
      'location': ?location,
      'name': ?name,
      'natGateway': ?natGateway?.toMap(),
      'prefixLength': ?prefixLength,
      'provisioningState': ?provisioningState,
      'publicIPAddressVersion': ?publicIPAddressVersion,
      'publicIPAddresses': ?switch (publicIPAddresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ReferencedPublicIpAddressResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGuid': ?resourceGuid,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customIPPrefix: pulumi.decodeNullableObject(
        map['customIPPrefix'],
        SubResourceResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipPrefix: pulumi.decodeOptional(map['ipPrefix'], pulumi.decodeString),
      ipTags: pulumi.decodeOptional(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(value, IpTagResponse.fromMap),
      ),
      loadBalancerFrontendIpConfiguration: pulumi.decodeNullableObject(
        map['loadBalancerFrontendIpConfiguration'],
        SubResourceResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      natGateway: pulumi.decodeNullableObject(
        map['natGateway'],
        NatGatewayResponse.fromMap,
      ),
      prefixLength: pulumi.decodeOptional(
        map['prefixLength'],
        pulumi.decodeInt,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddressVersion: pulumi.decodeOptional(
        map['publicIPAddressVersion'],
        pulumi.decodeString,
      ),
      publicIPAddresses: pulumi.decodeOptional(
        map['publicIPAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          ReferencedPublicIpAddressResponse.fromMap,
        ),
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        PublicIPPrefixSkuResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
