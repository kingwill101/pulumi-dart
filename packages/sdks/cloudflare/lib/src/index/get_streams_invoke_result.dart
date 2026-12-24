// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_streams_result.dart';

/// Result data returned by getStreams.
class const GetStreamsInvokeResult({
  /// The account identifier tag.
  final String? accountId,

  /// Alias for 'start'. Returns videos created after this date/time (RFC 3339 format).
  final String? after,

  /// Lists videos in ascending order of creation.
  final bool? asc,

  /// Alias for 'end'. Returns videos created before this date/time (RFC 3339 format).
  final String? before,

  /// A user-defined identifier for the media creator.
  final String? creator,

  /// Lists videos created before the specified date.
  final String? end,

  /// Filter by video ID(s). Can be a single ID or a comma-separated list of IDs.
  final String? id,

  /// Includes the total number of videos associated with the submitted query parameters.
  final bool? includeCounts,

  /// Maximum number of videos to return (default 1000, max 1000).
  final int? limit,

  /// Filter by live input ID to find videos associated with a specific live stream.
  final String? liveInputId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter by video name/UID(s). Can be a single name or a comma-separated list.
  final String? name,

  /// The items returned by the data source
  final List<GetStreamsResult>? results,

  /// Provides a partial word match of the `name` key in the `meta` field. Slow for medium to large video libraries. May be unavailable for very large libraries.
  final String? search,

  /// Lists videos created after the specified date.
  final String? start,

  /// Specifies the processing status for all quality levels for a video.
  /// Available values: "pendingupload", "downloading", "queued", "inprogress", "ready", "error", "live-inprogress".
  final String? status,

  /// Specifies whether the video is `vod` or `live`.
  final String? type,

  /// Provides a fast, exact string match on the `name` key in the `meta` field.
  final String? videoName,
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
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetStreamsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'search': ?search,
      'start': ?start,
      'status': ?status,
      'type': ?type,
      'videoName': ?videoName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      after: pulumi.decodeOptional(map['after'], pulumi.decodeString),
      asc: pulumi.decodeOptional(map['asc'], pulumi.decodeBool),
      before: pulumi.decodeOptional(map['before'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      end: pulumi.decodeOptional(map['end'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeCounts: pulumi.decodeOptional(
        map['includeCounts'],
        pulumi.decodeBool,
      ),
      limit: pulumi.decodeOptional(map['limit'], pulumi.decodeInt),
      liveInputId: pulumi.decodeOptional(
        map['liveInputId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetStreamsResult.fromMap),
      ),
      search: pulumi.decodeOptional(map['search'], pulumi.decodeString),
      start: pulumi.decodeOptional(map['start'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      videoName: pulumi.decodeOptional(map['videoName'], pulumi.decodeString),
    );
  }
}
