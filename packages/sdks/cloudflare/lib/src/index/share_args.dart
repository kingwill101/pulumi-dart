// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_excluded_recipient.dart';
import 'share_recipient.dart';
import 'share_resource.dart';

/// {@template pulumi_index_share_share_args_doc}
/// The set of arguments for Share.
/// {@endtemplate}
/// {@macro pulumi_index_share_share_args_doc}
class const ShareArgs({
  /// Account identifier.
  required final pulumi.Input<String> accountId,

  /// Accounts to exclude from an organization-targeted share. Only allowed when `recipients` contains no account entries. The share owner cannot be excluded. Duplicate entries are ignored.
  final pulumi.Input<List<ShareExcludedRecipient>?>? excludedRecipients,

  /// Include recipient counts in the response.
  final pulumi.Input<bool?>? includeRecipientCounts,

  /// Include resources in the response.
  final pulumi.Input<bool?>? includeResources,

  /// Include share tags in the response. `api` reads tags from the tag service; `mirror` reads a local, eventually consistent replica. If the tag lookup fails, the response omits `tags`.
  /// Available values: "api", "mirror".
  final pulumi.Input<String?>? includeTagsFrom,

  /// The name of the share.
  required final pulumi.Input<String> name,
  final pulumi.Input<List<ShareRecipient>?>? recipients,
  final pulumi.Input<List<ShareResource>?>? resources,

  /// Tags associated with the share.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'excludedRecipients':
          ?pulumi.Input.mapOptionalInputValue<
            List<ShareExcludedRecipient>,
            List<Map<String, dynamic>>
          >(
            excludedRecipients,
            (value) =>
                pulumi.Input.encodeList<
                  ShareExcludedRecipient,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includeRecipientCounts': ?includeRecipientCounts,
      'includeResources': ?includeResources,
      'includeTagsFrom': ?includeTagsFrom,
      'name': name,
      'recipients':
          ?pulumi.Input.mapOptionalInputValue<
            List<ShareRecipient>,
            List<Map<String, dynamic>>
          >(
            recipients,
            (value) =>
                pulumi.Input.encodeList<ShareRecipient, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ShareResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<ShareResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      excludedRecipients: pulumi.decodeOptionalInput(
        map['excludedRecipients'],
        (value) =>
            pulumi.decodeObjectList(value, ShareExcludedRecipient.fromMap),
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recipients: pulumi.decodeOptionalInput(
        map['recipients'],
        (value) => pulumi.decodeObjectList(value, ShareRecipient.fromMap),
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, ShareResource.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
