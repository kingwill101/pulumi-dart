// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_streams_get_streams_args_doc}
/// Arguments for getStreams.
/// {@endtemplate}
/// {@macro pulumi_index_get_streams_get_streams_args_doc}
class const GetStreamsArgs({
  /// The account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Alias for 'start'. Returns videos created after this date/time (RFC 3339 format).
  final pulumi.Input<String?>? after,

  /// Lists videos in ascending order of creation.
  final pulumi.Input<bool?>? asc,

  /// Alias for 'end'. Returns videos created before this date/time (RFC 3339 format).
  final pulumi.Input<String?>? before,

  /// A user-defined identifier for the media creator.
  final pulumi.Input<String?>? creator,

  /// Lists videos created before the specified date.
  final pulumi.Input<String?>? end,

  /// Filter by video ID(s). Can be a single ID or a comma-separated list of IDs.
  final pulumi.Input<String?>? id,

  /// Includes the total number of videos associated with the submitted query parameters.
  final pulumi.Input<bool?>? includeCounts,

  /// Maximum number of videos to return (default 1000, max 1000).
  final pulumi.Input<int?>? limit,

  /// Filter by live input ID to find videos associated with a specific live stream.
  final pulumi.Input<String?>? liveInputId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter by video name/UID(s). Can be a single name or a comma-separated list.
  final pulumi.Input<String?>? name,

  /// Provides a partial word match of the `name` key in the `meta` field. Slow for medium to large video libraries. May be unavailable for very large libraries.
  final pulumi.Input<String?>? search,

  /// Lists videos created after the specified date.
  final pulumi.Input<String?>? start,

  /// Specifies the processing status for all quality levels for a video.
  /// Available values: "pendingupload", "downloading", "queued", "inprogress", "ready", "error", "live-inprogress".
  final pulumi.Input<String?>? status,

  /// Specifies whether the video is `vod` or `live`.
  final pulumi.Input<String?>? type,

  /// Provides a fast, exact string match on the `name` key in the `meta` field.
  final pulumi.Input<String?>? videoName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'after': ?after,
      'asc': ?asc,
      'before': ?before,
      'creator': ?creator,
      'end': ?end,
      'id': ?id,
      'includeCounts': ?includeCounts,
      'limit': ?limit,
      'liveInputId': ?liveInputId,
      'maxItems': ?maxItems,
      'name': ?name,
      'search': ?search,
      'start': ?start,
      'status': ?status,
      'type': ?type,
      'videoName': ?videoName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      after: pulumi.decodeOptionalInput(map['after'], pulumi.decodeString),
      asc: pulumi.decodeOptionalInput(map['asc'], pulumi.decodeBool),
      before: pulumi.decodeOptionalInput(map['before'], pulumi.decodeString),
      creator: pulumi.decodeOptionalInput(map['creator'], pulumi.decodeString),
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      includeCounts: pulumi.decodeOptionalInput(
        map['includeCounts'],
        pulumi.decodeBool,
      ),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
      liveInputId: pulumi.decodeOptionalInput(
        map['liveInputId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      videoName: pulumi.decodeOptionalInput(
        map['videoName'],
        pulumi.decodeString,
      ),
    );
  }
}
