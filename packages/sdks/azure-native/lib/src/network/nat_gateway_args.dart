// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nat_gateway_sku.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_nat_gateway_args_doc}
/// The set of arguments for NatGateway.
/// {@endtemplate}
/// {@macro pulumi_network_nat_gateway_args_doc}
class const NatGatewayArgs({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The idle timeout of the nat gateway.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the nat gateway.
  final pulumi.Input<String?>? natGatewayName,

  /// An array of public ip addresses associated with the nat gateway resource.
  final pulumi.Input<List<SubResource>?>? publicIpAddresses,

  /// An array of public ip prefixes associated with the nat gateway resource.
  final pulumi.Input<List<SubResource>?>? publicIpPrefixes,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The nat gateway SKU.
  final pulumi.Input<NatGatewaySku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of availability zones denoting the zone in which Nat Gateway should be deployed.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'location': ?location,
      'natGatewayName': ?natGatewayName,
      'publicIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            publicIpAddresses,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'publicIpPrefixes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            publicIpPrefixes,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            NatGatewaySku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      natGatewayName: pulumi.decodeOptionalInput(
        map['natGatewayName'],
        pulumi.decodeString,
      ),
      publicIpAddresses: pulumi.decodeOptionalInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      publicIpPrefixes: pulumi.decodeOptionalInput(
        map['publicIpPrefixes'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], NatGatewaySku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
