// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_recipients_result_resource.dart';

class const GetShareRecipientsResult({
  /// Account identifier.
  required final pulumi.Input<String> accountId,

  /// The current state of the recipient relative to the share. The
  /// `desiredAssociationStatus` (not exposed in the response) tracks the
  /// target state set by the API; the background reconciliation workflow
  /// drives `currentAssociationStatus` toward it.
  required final pulumi.Input<String> associationStatus,

  /// When the object was created.
  required final pulumi.Input<String> created,

  /// Share Recipient identifier tag.
  required final pulumi.Input<String> id,

  /// When the object was last modified.
  required final pulumi.Input<String> modified,
  required final pulumi.Input<List<GetShareRecipientsResultResource>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'associationStatus': associationStatus,
      'created': created,
      'id': id,
      'modified': modified,
      'resources':
          pulumi.Input.mapInputValue<
            List<GetShareRecipientsResultResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  GetShareRecipientsResultResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      associationStatus: pulumi.decodeInput(
        map['associationStatus'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modified: pulumi.decodeInput(map['modified'], pulumi.decodeString),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetShareRecipientsResultResource.fromMap,
        ),
      ),
    );
  }
}
