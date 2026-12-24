// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_shares_get_shares_args_doc}
/// Arguments for getShares.
/// {@endtemplate}
/// {@macro pulumi_index_get_shares_get_shares_args_doc}
class const GetSharesArgs({
  /// Account identifier.
  required final pulumi.Input<String> accountId,

  /// Direction to sort objects.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Include recipient counts in the response.
  final pulumi.Input<bool?>? includeRecipientCounts,

  /// Include resources in the response.
  final pulumi.Input<bool?>? includeResources,

  /// Include share tags in the response. `api` reads tags from the tag service; `mirror` reads a local, eventually consistent replica. If the tag lookup fails, the response omits `tags`.
  /// Available values: "api", "mirror".
  final pulumi.Input<String?>? includeTagsFrom,

  /// Filter shares by kind.
  /// Available values: "sent", "received".
  final pulumi.Input<String?>? kind,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Order shares by values in the given field.
  /// Available values: "name", "created".
  final pulumi.Input<String?>? order,

  /// Filter share resources by resource_types.
  final pulumi.Input<List<String>?>? resourceTypes,

  /// Filter shares by status.
  /// Available values: "active", "deleting", "deleted".
  final pulumi.Input<String?>? status,

  /// Filter shares by tag. Each value is either `key=value` (matches shares whose tags contain that key/value pair) or `key` alone (matches shares that have any value for that key). May be repeated; multiple `tag` parameters are ANDed together. Maximum 20 `tag` parameters per request.
  final pulumi.Input<List<String>?>? tags,

  /// Filter shares by target_type.
  /// Available values: "account", "organization".
  final pulumi.Input<String?>? targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'direction': ?direction,
      'includeRecipientCounts': ?includeRecipientCounts,
      'includeResources': ?includeResources,
      'includeTagsFrom': ?includeTagsFrom,
      'kind': ?kind,
      'maxItems': ?maxItems,
      'order': ?order,
      'resourceTypes': ?resourceTypes,
      'status': ?status,
      'tags': ?tags,
      'targetType': ?targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      includeRecipientCounts: pulumi.decodeOptionalInput(
        map['includeRecipientCounts'],
        pulumi.decodeBool,
      ),
      includeResources: pulumi.decodeOptionalInput(
        map['includeResources'],
        pulumi.decodeBool,
      ),
      includeTagsFrom: pulumi.decodeOptionalInput(
        map['includeTagsFrom'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      resourceTypes: pulumi.decodeOptionalInput(
        map['resourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
    );
  }
}
