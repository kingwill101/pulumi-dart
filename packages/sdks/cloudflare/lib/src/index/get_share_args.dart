// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_filter.dart';

/// {@template pulumi_index_get_share_get_share_args_doc}
/// Arguments for getShare.
/// {@endtemplate}
/// {@macro pulumi_index_get_share_get_share_args_doc}
class const GetShareArgs({
  /// Account identifier.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetShareFilter?>? filter,

  /// Include recipient counts in the response.
  final pulumi.Input<bool?>? includeRecipientCounts,

  /// Include resources in the response.
  final pulumi.Input<bool?>? includeResources,

  /// Include share tags in the response. `api` reads tags from the tag service; `mirror` reads a local, eventually consistent replica. If the tag lookup fails, the response omits `tags`.
  /// Available values: "api", "mirror".
  final pulumi.Input<String?>? includeTagsFrom,

  /// Share identifier tag.
  final pulumi.Input<String?>? shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetShareFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'includeRecipientCounts': ?includeRecipientCounts,
      'includeResources': ?includeResources,
      'includeTagsFrom': ?includeTagsFrom,
      'shareId': ?shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetShareFilter.fromMap,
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
      shareId: pulumi.decodeOptionalInput(map['shareId'], pulumi.decodeString),
    );
  }
}
