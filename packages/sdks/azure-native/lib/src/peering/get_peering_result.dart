// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'peering_properties_direct_response.dart';
import 'peering_properties_exchange_response.dart';
import 'peering_sku_response.dart';

/// Result data returned by getPeering.
class const GetPeeringResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The properties that define a direct peering.
  final PeeringPropertiesDirectResponse? direct,

  /// The properties that define an exchange peering.
  final PeeringPropertiesExchangeResponse? exchange,

  /// The ID of the resource.
  final String? id,

  /// The kind of the peering.
  final String? kind,

  /// The location of the resource.
  final String? location,

  /// The name of the resource.
  final String? name,

  /// The location of the peering.
  final String? peeringLocation,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// The SKU that defines the tier and kind of the peering.
  final PeeringSkuResponse? sku,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'direct': ?direct?.toMap(),
      'exchange': ?exchange?.toMap(),
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'peeringLocation': ?peeringLocation,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      direct: pulumi.decodeNullableObject(
        map['direct'],
        PeeringPropertiesDirectResponse.fromMap,
      ),
      exchange: pulumi.decodeNullableObject(
        map['exchange'],
        PeeringPropertiesExchangeResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peeringLocation: pulumi.decodeOptional(
        map['peeringLocation'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], PeeringSkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
