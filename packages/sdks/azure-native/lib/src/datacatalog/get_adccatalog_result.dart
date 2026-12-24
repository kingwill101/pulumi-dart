// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'principals_response.dart';

/// Result data returned by getADCCatalog.
class const GetADCCatalogResult({
  /// Azure data catalog admin list.
  final List<PrincipalsResponse>? admins,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Automatic unit adjustment enabled or not.
  final bool? enableAutomaticUnitAdjustment,

  /// Resource etag
  final String? etag,

  /// Resource Id
  final String? id,

  /// Resource location
  final String? location,

  /// Resource name
  final String? name,

  /// Azure data catalog SKU.
  final String? sku,

  /// Azure data catalog provision status.
  final bool? successfullyProvisioned,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource type
  final String? type,

  /// Azure data catalog units.
  final int? units,

  /// Azure data catalog user list.
  final List<PrincipalsResponse>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admins': ?switch (admins) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PrincipalsResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'azureApiVersion': ?azureApiVersion,
      'enableAutomaticUnitAdjustment': ?enableAutomaticUnitAdjustment,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'sku': ?sku,
      'successfullyProvisioned': ?successfullyProvisioned,
      'tags': ?tags,
      'type': ?type,
      'units': ?units,
      'users': ?switch (users) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PrincipalsResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admins: pulumi.decodeOptional(
        map['admins'],
        (value) => pulumi.decodeObjectList(value, PrincipalsResponse.fromMap),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      enableAutomaticUnitAdjustment: pulumi.decodeOptional(
        map['enableAutomaticUnitAdjustment'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      successfullyProvisioned: pulumi.decodeOptional(
        map['successfullyProvisioned'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      units: pulumi.decodeOptional(map['units'], pulumi.decodeInt),
      users: pulumi.decodeOptional(
        map['users'],
        (value) => pulumi.decodeObjectList(value, PrincipalsResponse.fromMap),
      ),
    );
  }
}
