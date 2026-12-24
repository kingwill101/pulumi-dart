// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'peering_properties_direct.dart';
import 'peering_properties_exchange.dart';
import 'peering_sku.dart';

/// {@template pulumi_peering_peering_args_doc}
/// The set of arguments for Peering.
/// {@endtemplate}
/// {@macro pulumi_peering_peering_args_doc}
class const PeeringArgs({
  /// The properties that define a direct peering.
  final pulumi.Input<PeeringPropertiesDirect?>? direct,

  /// The properties that define an exchange peering.
  final pulumi.Input<PeeringPropertiesExchange?>? exchange,

  /// The kind of the peering.
  required final pulumi.Input<dynamic> kind,

  /// The location of the resource.
  final pulumi.Input<String?>? location,

  /// The location of the peering.
  final pulumi.Input<String?>? peeringLocation,

  /// The name of the peering.
  final pulumi.Input<String?>? peeringName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU that defines the tier and kind of the peering.
  required final pulumi.Input<PeeringSku> sku,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direct':
          ?pulumi.Input.mapOptionalInputValue<
            PeeringPropertiesDirect,
            Map<String, dynamic>
          >(direct, (value) => value.toMap()),
      'exchange':
          ?pulumi.Input.mapOptionalInputValue<
            PeeringPropertiesExchange,
            Map<String, dynamic>
          >(exchange, (value) => value.toMap()),
      'kind': kind,
      'location': ?location,
      'peeringLocation': ?peeringLocation,
      'peeringName': ?peeringName,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<PeeringSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direct: pulumi.decodeOptionalObjectInput(
        map['direct'],
        PeeringPropertiesDirect.fromMap,
      ),
      exchange: pulumi.decodeOptionalObjectInput(
        map['exchange'],
        PeeringPropertiesExchange.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      peeringLocation: pulumi.decodeOptionalInput(
        map['peeringLocation'],
        pulumi.decodeString,
      ),
      peeringName: pulumi.decodeOptionalInput(
        map['peeringName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], PeeringSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
