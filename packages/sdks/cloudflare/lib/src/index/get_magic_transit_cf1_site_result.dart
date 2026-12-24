// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_cf1_site_location.dart';

/// Result data returned by getMagicTransitCf1Site.
class const GetMagicTransitCf1SiteResult({
  /// Identifier
  final String? accountId,

  /// Identifier
  final String? cf1SiteId,
  final String? createdOn,

  /// A human-provided description of the CF1 Site.
  final String? description,

  /// Identifier
  final String? id,
  final GetMagicTransitCf1SiteLocation? location,
  final String? modifiedOn,

  /// A human-provided name describing the CF1 Site that should be unique within the account.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'cf1SiteId': ?cf1SiteId,
      'createdOn': ?createdOn,
      'description': ?description,
      'id': ?id,
      'location': ?location?.toMap(),
      'modifiedOn': ?modifiedOn,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      cf1SiteId: pulumi.decodeOptional(map['cf1SiteId'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeNullableObject(
        map['location'],
        GetMagicTransitCf1SiteLocation.fromMap,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
