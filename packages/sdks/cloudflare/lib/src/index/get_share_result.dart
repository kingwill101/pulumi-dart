// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_filter.dart';
import 'get_share_resource.dart';

/// Result data returned by getShare.
class const GetShareResult({
  /// Account identifier.
  final String? accountId,

  /// The display name of an account.
  final String? accountName,

  /// The number of recipients in the 'associated' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  final int? associatedRecipientCount,

  /// The number of recipients in the 'associating' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  final int? associatingRecipientCount,

  /// When the object was created.
  final String? created,

  /// The number of recipients in the 'disassociated' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  final int? disassociatedRecipientCount,

  /// The number of recipients in the 'disassociating' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  final int? disassociatingRecipientCount,
  final GetShareFilter? filter,

  /// Share identifier tag.
  final String? id,

  /// Include recipient counts in the response.
  final bool? includeRecipientCounts,

  /// Include resources in the response.
  final bool? includeResources,

  /// Include share tags in the response. `api` reads tags from the tag service; `mirror` reads a local, eventually consistent replica. If the tag lookup fails, the response omits `tags`.
  /// Available values: "api", "mirror".
  final String? includeTagsFrom,

  /// Available values: "sent", "received".
  final String? kind,

  /// When the object was last modified.
  final String? modified,

  /// The name of the share.
  final String? name,

  /// Organization identifier.
  final String? organizationId,

  /// A list of resources that are part of the share. This field is only included when requested via the 'include_resources' parameter.
  final List<GetShareResource>? resources,

  /// Share identifier tag.
  final String? shareId,

  /// Available values: "active", "deleting", "deleted".
  final String? status,

  /// Tags associated with the share. Included in create and update responses when tags are supplied, and in read responses when the `includeTagsFrom` parameter is set.
  final Map<String, String>? tags,

  /// Available values: "account", "organization".
  final String? targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'accountName': ?accountName,
      'associatedRecipientCount': ?associatedRecipientCount,
      'associatingRecipientCount': ?associatingRecipientCount,
      'created': ?created,
      'disassociatedRecipientCount': ?disassociatedRecipientCount,
      'disassociatingRecipientCount': ?disassociatingRecipientCount,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'includeRecipientCounts': ?includeRecipientCounts,
      'includeResources': ?includeResources,
      'includeTagsFrom': ?includeTagsFrom,
      'kind': ?kind,
      'modified': ?modified,
      'name': ?name,
      'organizationId': ?organizationId,
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetShareResource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'shareId': ?shareId,
      'status': ?status,
      'tags': ?tags,
      'targetType': ?targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      associatedRecipientCount: pulumi.decodeOptional(
        map['associatedRecipientCount'],
        pulumi.decodeInt,
      ),
      associatingRecipientCount: pulumi.decodeOptional(
        map['associatingRecipientCount'],
        pulumi.decodeInt,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      disassociatedRecipientCount: pulumi.decodeOptional(
        map['disassociatedRecipientCount'],
        pulumi.decodeInt,
      ),
      disassociatingRecipientCount: pulumi.decodeOptional(
        map['disassociatingRecipientCount'],
        pulumi.decodeInt,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetShareFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeRecipientCounts: pulumi.decodeOptional(
        map['includeRecipientCounts'],
        pulumi.decodeBool,
      ),
      includeResources: pulumi.decodeOptional(
        map['includeResources'],
        pulumi.decodeBool,
      ),
      includeTagsFrom: pulumi.decodeOptional(
        map['includeTagsFrom'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptional(
        map['organizationId'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, GetShareResource.fromMap),
      ),
      shareId: pulumi.decodeOptional(map['shareId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetType: pulumi.decodeOptional(map['targetType'], pulumi.decodeString),
    );
  }
}
