// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_sku_response.dart';
import 'sub_resource_response.dart';

/// Nat Gateway resource.
class const NatGatewayResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The idle timeout of the nat gateway.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The provisioning state of the NAT gateway resource.
  required final pulumi.Input<String> provisioningState,

  /// An array of public ip addresses associated with the nat gateway resource.
  final pulumi.Input<List<SubResourceResponse>?>? publicIpAddresses,

  /// An array of public ip prefixes associated with the nat gateway resource.
  final pulumi.Input<List<SubResourceResponse>?>? publicIpPrefixes,

  /// The resource GUID property of the NAT gateway resource.
  required final pulumi.Input<String> resourceGuid,

  /// The nat gateway SKU.
  final pulumi.Input<NatGatewaySkuResponse?>? sku,

  /// An array of references to the subnets using this nat gateway resource.
  required final pulumi.Input<List<SubResourceResponse>> subnets,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// A list of availability zones denoting the zone in which Nat Gateway should be deployed.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'location': ?location,
      'name': name,
      'provisioningState': provisioningState,
      'publicIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            publicIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicIpPrefixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            publicIpPrefixes,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGuid': resourceGuid,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            NatGatewaySkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'subnets':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'type': type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeOptionalInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      publicIpPrefixes: pulumi.decodeOptionalInput(
        map['publicIpPrefixes'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        NatGatewaySkuResponse.fromMap,
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
