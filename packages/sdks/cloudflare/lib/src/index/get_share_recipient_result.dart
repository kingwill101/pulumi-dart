// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_recipient_resource.dart';

/// Result data returned by getShareRecipient.
class const GetShareRecipientResult({
  /// Account identifier.
  final String? accountId,

  /// The current state of the recipient relative to the share. The
  /// `desiredAssociationStatus` (not exposed in the response) tracks the
  /// target state set by the API; the background reconciliation workflow
  /// drives `currentAssociationStatus` toward it.
  final String? associationStatus,

  /// When the object was created.
  final String? created,

  /// Share Recipient identifier tag.
  final String? id,

  /// Include resources in the response.
  final bool? includeResources,

  /// When the object was last modified.
  final String? modified,

  /// Share Recipient identifier tag.
  final String? recipientId,
  final List<GetShareRecipientResource>? resources,

  /// Share identifier tag.
  final String? shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'associationStatus': ?associationStatus,
      'created': ?created,
      'id': ?id,
      'includeResources': ?includeResources,
      'modified': ?modified,
      'recipientId': ?recipientId,
      'resources': ?switch (resources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetShareRecipientResource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'shareId': ?shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      associationStatus: pulumi.decodeOptional(
        map['associationStatus'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeResources: pulumi.decodeOptional(
        map['includeResources'],
        pulumi.decodeBool,
      ),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      recipientId: pulumi.decodeOptional(
        map['recipientId'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptional(
        map['resources'],
        (value) =>
            pulumi.decodeObjectList(value, GetShareRecipientResource.fromMap),
      ),
      shareId: pulumi.decodeOptional(map['shareId'], pulumi.decodeString),
    );
  }
}
