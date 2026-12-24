// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_catalog_catalog_adogit.dart';
import 'get_catalog_catalog_github.dart';

/// Result data returned by getCatalog.
class const GetCatalogResult({
  /// A `catalogAdogit` block as defined below.
  final List<GetCatalogCatalogAdogit>? catalogAdogits,

  /// A `catalogGithub` block as defined below.
  final List<GetCatalogCatalogGithub>? catalogGithubs,
  final String? devCenterId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogAdogits': ?switch (catalogAdogits) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogCatalogAdogit,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'catalogGithubs': ?switch (catalogGithubs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCatalogCatalogGithub,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'devCenterId': ?devCenterId,
      'id': ?id,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogAdogits: pulumi.decodeOptional(
        map['catalogAdogits'],
        (value) =>
            pulumi.decodeObjectList(value, GetCatalogCatalogAdogit.fromMap),
      ),
      catalogGithubs: pulumi.decodeOptional(
        map['catalogGithubs'],
        (value) =>
            pulumi.decodeObjectList(value, GetCatalogCatalogGithub.fromMap),
      ),
      devCenterId: pulumi.decodeOptional(
        map['devCenterId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
