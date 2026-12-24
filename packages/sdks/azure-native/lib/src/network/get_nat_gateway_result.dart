// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_sku_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getNatGateway.
class const GetNatGatewayResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// The idle timeout of the nat gateway.
  final int? idleTimeoutInMinutes,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the NAT gateway resource.
  final String? provisioningState,

  /// An array of public ip addresses associated with the nat gateway resource.
  final List<SubResourceResponse>? publicIpAddresses,

  /// An array of public ip prefixes associated with the nat gateway resource.
  final List<SubResourceResponse>? publicIpPrefixes,

  /// The resource GUID property of the NAT gateway resource.
  final String? resourceGuid,

  /// The nat gateway SKU.
  final NatGatewaySkuResponse? sku,

  /// An array of references to the subnets using this nat gateway resource.
  final List<SubResourceResponse>? subnets,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// A list of availability zones denoting the zone in which Nat Gateway should be deployed.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'publicIpAddresses': ?switch (publicIpAddresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'publicIpPrefixes': ?switch (publicIpPrefixes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceGuid': ?resourceGuid,
      'sku': ?sku?.toMap(),
      'subnets': ?switch (subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptional(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeOptional(
        map['publicIpAddresses'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      publicIpPrefixes: pulumi.decodeOptional(
        map['publicIpPrefixes'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        NatGatewaySkuResponse.fromMap,
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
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
