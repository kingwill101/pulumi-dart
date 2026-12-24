// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_info_response.dart';

/// Represents bookmark timeline item.
class const BookmarkTimelineItemResponse({
  /// The bookmark azure resource id.
  required final pulumi.Input<String> azureResourceId,

  /// Describes a user that created the bookmark
  final pulumi.Input<UserInfoResponse?>? createdBy,

  /// The bookmark display name.
  final pulumi.Input<String?>? displayName,

  /// The bookmark end time.
  final pulumi.Input<String?>? endTimeUtc,

  /// The bookmark event time.
  final pulumi.Input<String?>? eventTime,

  /// The entity query kind
  /// Expected value is 'Bookmark'.
  required final pulumi.Input<String> kind,

  /// List of labels relevant to this bookmark
  final pulumi.Input<List<String>?>? labels,

  /// The notes of the bookmark
  final pulumi.Input<String?>? notes,

  /// The bookmark start time.
  final pulumi.Input<String?>? startTimeUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureResourceId': azureResourceId,
      'createdBy':
          ?pulumi.Input.mapOptionalInputValue<
            UserInfoResponse,
            Map<String, dynamic>
          >(createdBy, (value) => value.toMap()),
      'displayName': ?displayName,
      'endTimeUtc': ?endTimeUtc,
      'eventTime': ?eventTime,
      'kind': kind,
      'labels': ?labels,
      'notes': ?notes,
      'startTimeUtc': ?startTimeUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureResourceId: pulumi.decodeInput(
        map['azureResourceId'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalObjectInput(
        map['createdBy'],
        UserInfoResponse.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endTimeUtc: pulumi.decodeOptionalInput(
        map['endTimeUtc'],
        pulumi.decodeString,
      ),
      eventTime: pulumi.decodeOptionalInput(
        map['eventTime'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      startTimeUtc: pulumi.decodeOptionalInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
