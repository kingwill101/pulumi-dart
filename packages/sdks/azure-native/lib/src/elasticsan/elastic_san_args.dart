// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku.dart';

/// {@template pulumi_elasticsan_elastic_san_args_doc}
/// The set of arguments for ElasticSan.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_elastic_san_args_doc}
class const ElasticSanArgs({
  /// Logical zone for Elastic San resource; example: ["1"].
  final pulumi.Input<List<String>?>? availabilityZones,

  /// Base size of the Elastic San appliance in TiB.
  required final pulumi.Input<double> baseSizeTiB,

  /// The name of the ElasticSan.
  final pulumi.Input<String?>? elasticSanName,

  /// Extended size of the Elastic San appliance in TiB.
  required final pulumi.Input<double> extendedCapacitySizeTiB,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Allow or disallow public network access to ElasticSan. Value is optional but if passed in, must be 'Enabled' or 'Disabled'.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// resource sku
  required final pulumi.Input<Sku> sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'baseSizeTiB': baseSizeTiB,
      'elasticSanName': ?elasticSanName,
      'extendedCapacitySizeTiB': extendedCapacitySizeTiB,
      'location': ?location,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      baseSizeTiB: pulumi.decodeInput(map['baseSizeTiB'], pulumi.decodeNumber),
      elasticSanName: pulumi.decodeOptionalInput(
        map['elasticSanName'],
        pulumi.decodeString,
      ),
      extendedCapacitySizeTiB: pulumi.decodeInput(
        map['extendedCapacitySizeTiB'],
        pulumi.decodeNumber,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], Sku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
