// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_site_location.dart';

/// Result data returned by getSite.
class const GetSiteResult({
  /// ARN of the site.
  final String? arn,

  /// Description of the site.
  final String? description,
  final String? globalNetworkId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Site location as documented below.
  final List<GetSiteLocation>? locations,
  final String? siteId,

  /// Key-value tags for the Site.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'globalNetworkId': ?globalNetworkId,
      'id': ?id,
      'locations': ?switch (locations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSiteLocation, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'siteId': ?siteId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      globalNetworkId: pulumi.decodeOptional(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, GetSiteLocation.fromMap),
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
