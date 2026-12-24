// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_link_bandwidth.dart';

/// Result data returned by getLink.
class const GetLinkResult({
  /// ARN of the link.
  final String? arn,

  /// Upload speed and download speed of the link as documented below
  final List<GetLinkBandwidth>? bandwidths,

  /// Description of the link.
  final String? description,
  final String? globalNetworkId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? linkId,

  /// Provider of the link.
  final String? providerName,

  /// ID of the site.
  final String? siteId,

  /// Key-value tags for the link.
  final Map<String, String>? tags,

  /// Type of the link.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bandwidths': ?switch (bandwidths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetLinkBandwidth, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'description': ?description,
      'globalNetworkId': ?globalNetworkId,
      'id': ?id,
      'linkId': ?linkId,
      'providerName': ?providerName,
      'siteId': ?siteId,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      bandwidths: pulumi.decodeOptional(
        map['bandwidths'],
        (value) => pulumi.decodeObjectList(value, GetLinkBandwidth.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      globalNetworkId: pulumi.decodeOptional(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      linkId: pulumi.decodeOptional(map['linkId'], pulumi.decodeString),
      providerName: pulumi.decodeOptional(
        map['providerName'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
