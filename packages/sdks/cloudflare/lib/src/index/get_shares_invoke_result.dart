// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_shares_result.dart';

/// Result data returned by getShares.
class const GetSharesInvokeResult({
  /// Account identifier.
  final String? accountId,

  /// Direction to sort objects.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Include recipient counts in the response.
  final bool? includeRecipientCounts,

  /// Include resources in the response.
  final bool? includeResources,

  /// Include share tags in the response. `api` reads tags from the tag service; `mirror` reads a local, eventually consistent replica. If the tag lookup fails, the response omits `tags`.
  /// Available values: "api", "mirror".
  final String? includeTagsFrom,

  /// Filter shares by kind.
  /// Available values: "sent", "received".
  final String? kind,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Order shares by values in the given field.
  /// Available values: "name", "created".
  final String? order,

  /// Filter share resources by resource_types.
  final List<String>? resourceTypes,

  /// The items returned by the data source
  final List<GetSharesResult>? results,

  /// Filter shares by status.
  /// Available values: "active", "deleting", "deleted".
  final String? status,

  /// Filter shares by tag. Each value is either `key=value` (matches shares whose tags contain that key/value pair) or `key` alone (matches shares that have any value for that key). May be repeated; multiple `tag` parameters are ANDed together. Maximum 20 `tag` parameters per request.
  final List<String>? tags,

  /// Filter shares by target_type.
  /// Available values: "account", "organization".
  final String? targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'includeRecipientCounts': ?includeRecipientCounts,
      'includeResources': ?includeResources,
      'includeTagsFrom': ?includeTagsFrom,
      'kind': ?kind,
      'maxItems': ?maxItems,
      'order': ?order,
      'resourceTypes': ?resourceTypes,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSharesResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'status': ?status,
      'tags': ?tags,
      'targetType': ?targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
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
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      resourceTypes: pulumi.decodeOptional(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetSharesResult.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetType: pulumi.decodeOptional(map['targetType'], pulumi.decodeString),
    );
  }
}
