// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_recipient_resource.dart';

/// Input properties used for looking up and filtering ShareRecipient resources.
class const ShareRecipientState({
  /// Account identifier.
  final pulumi.Input<String?>? accountId,

  /// The current state of the recipient relative to the share. The
  /// `desiredAssociationStatus` (not exposed in the response) tracks the
  /// target state set by the API; the background reconciliation workflow
  /// drives `currentAssociationStatus` toward it.
  final pulumi.Input<String?>? associationStatus,

  /// When the object was created.
  final pulumi.Input<String?>? created,

  /// Include resources in the response.
  final pulumi.Input<bool?>? includeResources,

  /// When the object was last modified.
  final pulumi.Input<String?>? modified,

  /// The account that will receive the share.
  final pulumi.Input<String?>? recipientAccountId,
  final pulumi.Input<List<ShareRecipientResource>?>? resources,

  /// Share identifier tag.
  final pulumi.Input<String?>? shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'associationStatus': ?associationStatus,
      'created': ?created,
      'includeResources': ?includeResources,
      'modified': ?modified,
      'recipientAccountId': ?recipientAccountId,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ShareRecipientResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  ShareRecipientResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'shareId': ?shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      associationStatus: pulumi.decodeOptionalInput(
        map['associationStatus'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      includeResources: pulumi.decodeOptionalInput(
        map['includeResources'],
        pulumi.decodeBool,
      ),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      recipientAccountId: pulumi.decodeOptionalInput(
        map['recipientAccountId'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) =>
            pulumi.decodeObjectList(value, ShareRecipientResource.fromMap),
      ),
      shareId: pulumi.decodeOptionalInput(map['shareId'], pulumi.decodeString),
    );
  }
}
