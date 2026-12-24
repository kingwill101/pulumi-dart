// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_site_filter.dart';
import 'get_magic_transit_site_location.dart';

/// Result data returned by getMagicTransitSite.
class const GetMagicTransitSiteResult({
  /// Identifier
  final String? accountId,

  /// Magic Connector identifier tag.
  final String? connectorId,
  final String? description,
  final GetMagicTransitSiteFilter? filter,

  /// Site high availability mode. If set to true, the site can have two connectors and runs in high availability mode.
  final bool? haMode,

  /// Identifier
  final String? id,

  /// Location of site in latitude and longitude.
  final GetMagicTransitSiteLocation? location,

  /// The name of the site.
  final String? name,

  /// Magic Connector identifier tag. Used when high availability mode is on.
  final String? secondaryConnectorId,

  /// Identifier
  final String? siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'connectorId': ?connectorId,
      'description': ?description,
      'filter': ?filter?.toMap(),
      'haMode': ?haMode,
      'id': ?id,
      'location': ?location?.toMap(),
      'name': ?name,
      'secondaryConnectorId': ?secondaryConnectorId,
      'siteId': ?siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      connectorId: pulumi.decodeOptional(
        map['connectorId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetMagicTransitSiteFilter.fromMap,
      ),
      haMode: pulumi.decodeOptional(map['haMode'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeNullableObject(
        map['location'],
        GetMagicTransitSiteLocation.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      secondaryConnectorId: pulumi.decodeOptional(
        map['secondaryConnectorId'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
    );
  }
}
