// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_stream_input.dart';
import 'get_stream_playback.dart';
import 'get_stream_public_details.dart';
import 'get_stream_status.dart';
import 'get_stream_watermark.dart';

/// Result data returned by getStream.
class const GetStreamResult({
  /// The account identifier tag.
  final String? accountId,

  /// Lists the origins allowed to display the video. Enter allowed origin domains in an array and use `*` for wildcard subdomains. Empty arrays allow the video to be viewed on any origin.
  final List<String>? allowedOrigins,

  /// The unique identifier of the source video this video was clipped from.
  final String? clippedFrom,

  /// The date and time the media item was created.
  final String? created,

  /// A user-defined identifier for the media creator.
  final String? creator,

  /// The account's unique customer code.
  final String? customerCode,

  /// The duration of the video in seconds. A value of `-1` means the duration is unknown. The duration becomes available after the upload and before the video is ready.
  final double? duration,

  /// Specifies whether to generate a preview rendition before the standard encoding ladder. `default` generates only the standard encoding ladder. `previewFirst` generates a preview rendition first.
  /// Available values: "default", "previewFirst".
  final String? encodingMode,

  /// A Cloudflare-generated unique identifier for a media item.
  final String? identifier,
  final GetStreamInput? input,

  /// The live input ID used to upload a video with Stream Live.
  final String? liveInput,

  /// The maximum duration in seconds for a video upload. Can be set for a video that is not yet uploaded to limit its duration. Uploads that exceed the specified duration will fail during processing. A value of `-1` means the value is unknown.
  final int? maxDurationSeconds,

  /// The maximum size in bytes for the video upload.
  final int? maxSizeBytes,

  /// A user modifiable key-value store used to reference other systems of record for managing videos.
  final String? meta,

  /// The date and time the media item was last modified.
  final String? modified,
  final GetStreamPlayback? playback,

  /// The video's preview page URI. This field is omitted until encoding is complete.
  final String? preview,

  /// Reports the current status of preview generation. This value is `null` when `encodingMode` is `default`.
  /// Available values: "pending", "ready", "error", "not-eligible-container", "not-eligible-video-codec", "not-eligible-audio-codec", "not-eligible-resolution", "not-eligible-bitrate", "not-eligible-gop", "not-eligible-pixel-format", "not-eligible-edit-list".
  final String? previewStatus,

  /// Public details for the video including title, share link, channel link, and logo.
  final GetStreamPublicDetails? publicDetails,

  /// Indicates whether the video is playable. The field is empty if the video is not ready for viewing or the live stream is still in progress.
  final bool? readyToStream,

  /// Indicates the time at which the video became playable. The field is empty if the video is not ready for viewing or the live stream is still in progress.
  final String? readyToStreamAt,

  /// Indicates whether the video can be a accessed using the UID. When set to `true`, a signed token must be generated with a signing key to view the video.
  final bool? requireSignedUrls,

  /// Indicates the date and time at which the video will be deleted. Omit the field to indicate no change, or include with a `null` value to remove an existing scheduled deletion. If specified, must be at least 30 days from upload time.
  final String? scheduledDeletion,

  /// The size of the media item in bytes.
  final double? size,

  /// Specifies a detailed status for a video. If the `state` is `inprogress` or `error`, the `step` field returns `encoding` or `manifest`. If the `state` is `inprogress`, `pctComplete` returns a number between 0 and 100 to indicate the approximate percent of completion. If the `state` is `error`, `errorReasonCode` and `errorReasonText` provide additional details.
  final GetStreamStatus? status,

  /// The media item's thumbnail URI. This field is omitted until encoding is complete.
  final String? thumbnail,

  /// The timestamp for a thumbnail image calculated as a percentage value of the video's duration. To convert from a second-wise timestamp to a percentage, divide the desired timestamp by the total duration of the video.  If this value is not set, the default thumbnail image is taken from 0s of the video.
  final double? thumbnailTimestampPct,

  /// A Cloudflare-generated unique identifier for a media item.
  final String? uid,

  /// The date and time when the video upload URL is no longer valid for direct user uploads.
  final String? uploadExpiry,

  /// The date and time the media item was uploaded.
  final String? uploaded,
  final GetStreamWatermark? watermark,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowedOrigins': ?allowedOrigins,
      'clippedFrom': ?clippedFrom,
      'created': ?created,
      'creator': ?creator,
      'customerCode': ?customerCode,
      'duration': ?duration,
      'encodingMode': ?encodingMode,
      'identifier': ?identifier,
      'input': ?input?.toMap(),
      'liveInput': ?liveInput,
      'maxDurationSeconds': ?maxDurationSeconds,
      'maxSizeBytes': ?maxSizeBytes,
      'meta': ?meta,
      'modified': ?modified,
      'playback': ?playback?.toMap(),
      'preview': ?preview,
      'previewStatus': ?previewStatus,
      'publicDetails': ?publicDetails?.toMap(),
      'readyToStream': ?readyToStream,
      'readyToStreamAt': ?readyToStreamAt,
      'requireSignedUrls': ?requireSignedUrls,
      'scheduledDeletion': ?scheduledDeletion,
      'size': ?size,
      'status': ?status?.toMap(),
      'thumbnail': ?thumbnail,
      'thumbnailTimestampPct': ?thumbnailTimestampPct,
      'uid': ?uid,
      'uploadExpiry': ?uploadExpiry,
      'uploaded': ?uploaded,
      'watermark': ?watermark?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      allowedOrigins: pulumi.decodeOptional(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clippedFrom: pulumi.decodeOptional(
        map['clippedFrom'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      customerCode: pulumi.decodeOptional(
        map['customerCode'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeNumber),
      encodingMode: pulumi.decodeOptional(
        map['encodingMode'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptional(map['identifier'], pulumi.decodeString),
      input: pulumi.decodeNullableObject(map['input'], GetStreamInput.fromMap),
      liveInput: pulumi.decodeOptional(map['liveInput'], pulumi.decodeString),
      maxDurationSeconds: pulumi.decodeOptional(
        map['maxDurationSeconds'],
        pulumi.decodeInt,
      ),
      maxSizeBytes: pulumi.decodeOptional(
        map['maxSizeBytes'],
        pulumi.decodeInt,
      ),
      meta: pulumi.decodeOptional(map['meta'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      playback: pulumi.decodeNullableObject(
        map['playback'],
        GetStreamPlayback.fromMap,
      ),
      preview: pulumi.decodeOptional(map['preview'], pulumi.decodeString),
      previewStatus: pulumi.decodeOptional(
        map['previewStatus'],
        pulumi.decodeString,
      ),
      publicDetails: pulumi.decodeNullableObject(
        map['publicDetails'],
        GetStreamPublicDetails.fromMap,
      ),
      readyToStream: pulumi.decodeOptional(
        map['readyToStream'],
        pulumi.decodeBool,
      ),
      readyToStreamAt: pulumi.decodeOptional(
        map['readyToStreamAt'],
        pulumi.decodeString,
      ),
      requireSignedUrls: pulumi.decodeOptional(
        map['requireSignedUrls'],
        pulumi.decodeBool,
      ),
      scheduledDeletion: pulumi.decodeOptional(
        map['scheduledDeletion'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeNumber),
      status: pulumi.decodeNullableObject(
        map['status'],
        GetStreamStatus.fromMap,
      ),
      thumbnail: pulumi.decodeOptional(map['thumbnail'], pulumi.decodeString),
      thumbnailTimestampPct: pulumi.decodeOptional(
        map['thumbnailTimestampPct'],
        pulumi.decodeNumber,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      uploadExpiry: pulumi.decodeOptional(
        map['uploadExpiry'],
        pulumi.decodeString,
      ),
      uploaded: pulumi.decodeOptional(map['uploaded'], pulumi.decodeString),
      watermark: pulumi.decodeNullableObject(
        map['watermark'],
        GetStreamWatermark.fromMap,
      ),
    );
  }
}
