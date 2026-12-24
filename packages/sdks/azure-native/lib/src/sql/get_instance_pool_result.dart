// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_response.dart';

/// Result data returned by getInstancePool.
class const GetInstancePoolResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The Dns Zone that the managed instance pool is in.
  final String? dnsZone,

  /// Resource ID.
  final String? id,

  /// The license type. Possible values are 'LicenseIncluded' (price for SQL license is included) and 'BasePrice' (without SQL license price).
  final String? licenseType,

  /// Resource location.
  final String? location,

  /// Specifies maintenance configuration id to apply to this managed instance.
  final String? maintenanceConfigurationId,

  /// Resource name.
  final String? name,

  /// The name and tier of the SKU.
  final SkuResponse? sku,

  /// Resource ID of the subnet to place this instance pool in.
  final String? subnetId,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,

  /// Count of vCores belonging to this instance pool.
  final int? vCores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dnsZone': ?dnsZone,
      'id': ?id,
      'licenseType': ?licenseType,
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'name': ?name,
      'sku': ?sku?.toMap(),
      'subnetId': ?subnetId,
      'tags': ?tags,
      'type': ?type,
      'vCores': ?vCores,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dnsZone: pulumi.decodeOptional(map['dnsZone'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceConfigurationId: pulumi.decodeOptional(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vCores: pulumi.decodeOptional(map['vCores'], pulumi.decodeInt),
    );
  }
}
