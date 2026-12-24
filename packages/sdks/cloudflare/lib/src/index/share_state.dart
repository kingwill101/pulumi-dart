// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_excluded_recipient.dart';
import 'share_recipient.dart';
import 'share_resource.dart';

/// Input properties used for looking up and filtering Share resources.
class const ShareState({
  /// Account identifier.
  final pulumi.Input<String?>? accountId,

  /// The display name of an account.
  final pulumi.Input<String?>? accountName,

  /// The number of recipients in the 'associated' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  final pulumi.Input<int?>? associatedRecipientCount,

  /// The number of recipients in the 'associating' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  final pulumi.Input<int?>? associatingRecipientCount,

  /// When the object was created.
  final pulumi.Input<String?>? created,

  /// The number of recipients in the 'disassociated' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  final pulumi.Input<int?>? disassociatedRecipientCount,

  /// The number of recipients in the 'disassociating' state. This field is only included when requested via the 'include*recipient*counts' parameter.
  final pulumi.Input<int?>? disassociatingRecipientCount,

  /// Accounts to exclude from an organization-targeted share. Only allowed when `recipients` contains no account entries. The share owner cannot be excluded. Duplicate entries are ignored.
  final pulumi.Input<List<ShareExcludedRecipient>?>? excludedRecipients,

  /// Include recipient counts in the response.
  final pulumi.Input<bool?>? includeRecipientCounts,

  /// Include resources in the response.
  final pulumi.Input<bool?>? includeResources,

  /// Include share tags in the response. `api` reads tags from the tag service; `mirror` reads a local, eventually consistent replica. If the tag lookup fails, the response omits `tags`.
  /// Available values: "api", "mirror".
  final pulumi.Input<String?>? includeTagsFrom,

  /// Available values: "sent", "received".
  final pulumi.Input<String?>? kind,

  /// When the object was last modified.
  final pulumi.Input<String?>? modified,

  /// The name of the share.
  final pulumi.Input<String?>? name,

  /// Organization identifier.
  final pulumi.Input<String?>? organizationId,
  final pulumi.Input<List<ShareRecipient>?>? recipients,
  final pulumi.Input<List<ShareResource>?>? resources,

  /// Available values: "active", "deleting", "deleted".
  final pulumi.Input<String?>? status,

  /// Tags associated with the share.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Available values: "account", "organization".
  final pulumi.Input<String?>? targetType,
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
      'kind': ?kind,
      'modified': ?modified,
      'name': ?name,
      'organizationId': ?organizationId,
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
      'status': ?status,
      'tags': ?tags,
      'targetType': ?targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      associatedRecipientCount: pulumi.decodeOptionalInput(
        map['associatedRecipientCount'],
        pulumi.decodeInt,
      ),
      associatingRecipientCount: pulumi.decodeOptionalInput(
        map['associatingRecipientCount'],
        pulumi.decodeInt,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      disassociatedRecipientCount: pulumi.decodeOptionalInput(
        map['disassociatedRecipientCount'],
        pulumi.decodeInt,
      ),
      disassociatingRecipientCount: pulumi.decodeOptionalInput(
        map['disassociatingRecipientCount'],
        pulumi.decodeInt,
      ),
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
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      recipients: pulumi.decodeOptionalInput(
        map['recipients'],
        (value) => pulumi.decodeObjectList(value, ShareRecipient.fromMap),
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(value, ShareResource.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
    );
  }
}
