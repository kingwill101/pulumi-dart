// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_input.dart';
import 'stream_playback.dart';
import 'stream_public_details.dart';
import 'stream_status.dart';
import 'stream_watermark.dart';

/// Input properties used for looking up and filtering Stream resources.
class const StreamState({
  /// The account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Lists the origins allowed to display the video. Enter allowed origin domains in an array and use `*` for wildcard subdomains. Empty arrays allow the video to be viewed on any origin.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// The unique identifier of the source video this video was clipped from.
  final pulumi.Input<String?>? clippedFrom,

  /// The date and time the media item was created.
  final pulumi.Input<String?>? created,

  /// A user-defined identifier for the media creator.
  final pulumi.Input<String?>? creator,

  /// The account's unique customer code.
  final pulumi.Input<String?>? customerCode,

  /// Provisions a URL to let your end users upload videos directly to Cloudflare Stream without exposing your API token to clients.
  final pulumi.Input<bool?>? directUser,

  /// The duration of the video in seconds. A value of `-1` means the duration is unknown. The duration becomes available after the upload and before the video is ready.
  final pulumi.Input<double?>? duration,

  /// Specifies whether to generate a preview rendition before the standard encoding ladder. `default` generates only the standard encoding ladder. `previewFirst` generates a preview rendition first.
  /// Available values: "default", "previewFirst".
  final pulumi.Input<String?>? encodingMode,

  /// A Cloudflare-generated unique identifier for a media item.
  final pulumi.Input<String?>? identifier,
  final pulumi.Input<StreamInput?>? input,

  /// The live input ID used to upload a video with Stream Live.
  final pulumi.Input<String?>? liveInput,

  /// The maximum duration in seconds for a video upload. Can be set for a video that is not yet uploaded to limit its duration. Uploads that exceed the specified duration will fail during processing. A value of `-1` means the value is unknown.
  final pulumi.Input<int?>? maxDurationSeconds,

  /// The maximum size in bytes for the video upload.
  final pulumi.Input<int?>? maxSizeBytes,

  /// A user modifiable key-value store used to reference other systems of record for managing videos.
  final pulumi.Input<String?>? meta,

  /// The date and time the media item was last modified.
  final pulumi.Input<String?>? modified,
  final pulumi.Input<StreamPlayback?>? playback,

  /// The video's preview page URI. This field is omitted until encoding is complete.
  final pulumi.Input<String?>? preview,

  /// Reports the current status of preview generation. This value is `null` when `encodingMode` is `default`.
  /// Available values: "pending", "ready", "error", "not-eligible-container", "not-eligible-video-codec", "not-eligible-audio-codec", "not-eligible-resolution", "not-eligible-bitrate", "not-eligible-gop", "not-eligible-pixel-format", "not-eligible-edit-list".
  final pulumi.Input<String?>? previewStatus,

  /// Public details for the video including title, share link, channel link, and logo.
  final pulumi.Input<StreamPublicDetails?>? publicDetails,

  /// Indicates whether the video is playable. The field is empty if the video is not ready for viewing or the live stream is still in progress.
  final pulumi.Input<bool?>? readyToStream,

  /// Indicates the time at which the video became playable. The field is empty if the video is not ready for viewing or the live stream is still in progress.
  final pulumi.Input<String?>? readyToStreamAt,

  /// Indicates whether the video can be a accessed using the UID. When set to `true`, a signed token must be generated with a signing key to view the video.
  final pulumi.Input<bool?>? requireSignedUrls,

  /// Indicates the date and time at which the video will be deleted. Omit the field to indicate no change, or include with a `null` value to remove an existing scheduled deletion. If specified, must be at least 30 days from upload time.
  final pulumi.Input<String?>? scheduledDeletion,

  /// The size of the media item in bytes.
  final pulumi.Input<double?>? size,

  /// Specifies a detailed status for a video. If the `state` is `inprogress` or `error`, the `step` field returns `encoding` or `manifest`. If the `state` is `inprogress`, `pctComplete` returns a number between 0 and 100 to indicate the approximate percent of completion. If the `state` is `error`, `errorReasonCode` and `errorReasonText` provide additional details.
  final pulumi.Input<StreamStatus?>? status,

  /// The media item's thumbnail URI. This field is omitted until encoding is complete.
  final pulumi.Input<String?>? thumbnail,

  /// The timestamp for a thumbnail image calculated as a percentage value of the video's duration. To convert from a second-wise timestamp to a percentage, divide the desired timestamp by the total duration of the video.  If this value is not set, the default thumbnail image is taken from 0s of the video.
  final pulumi.Input<double?>? thumbnailTimestampPct,

  /// The unique identifier for the video. Can be used to verify the video being updated.
  final pulumi.Input<String?>? uid,

  /// The date and time when the video upload URL is no longer valid for direct user uploads.
  final pulumi.Input<String?>? uploadExpiry,

  /// The date and time the media item was uploaded.
  final pulumi.Input<String?>? uploaded,
  final pulumi.Input<StreamWatermark?>? watermark,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowedOrigins': ?allowedOrigins,
      'clippedFrom': ?clippedFrom,
      'created': ?created,
      'creator': ?creator,
      'customerCode': ?customerCode,
      'directUser': ?directUser,
      'duration': ?duration,
      'encodingMode': ?encodingMode,
      'identifier': ?identifier,
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            StreamInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'liveInput': ?liveInput,
      'maxDurationSeconds': ?maxDurationSeconds,
      'maxSizeBytes': ?maxSizeBytes,
      'meta': ?meta,
      'modified': ?modified,
      'playback':
          ?pulumi.Input.mapOptionalInputValue<
            StreamPlayback,
            Map<String, dynamic>
          >(playback, (value) => value.toMap()),
      'preview': ?preview,
      'previewStatus': ?previewStatus,
      'publicDetails':
          ?pulumi.Input.mapOptionalInputValue<
            StreamPublicDetails,
            Map<String, dynamic>
          >(publicDetails, (value) => value.toMap()),
      'readyToStream': ?readyToStream,
      'readyToStreamAt': ?readyToStreamAt,
      'requireSignedUrls': ?requireSignedUrls,
      'scheduledDeletion': ?scheduledDeletion,
      'size': ?size,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            StreamStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'thumbnail': ?thumbnail,
      'thumbnailTimestampPct': ?thumbnailTimestampPct,
      'uid': ?uid,
      'uploadExpiry': ?uploadExpiry,
      'uploaded': ?uploaded,
      'watermark':
          ?pulumi.Input.mapOptionalInputValue<
            StreamWatermark,
            Map<String, dynamic>
          >(watermark, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clippedFrom: pulumi.decodeOptionalInput(
        map['clippedFrom'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      creator: pulumi.decodeOptionalInput(map['creator'], pulumi.decodeString),
      customerCode: pulumi.decodeOptionalInput(
        map['customerCode'],
        pulumi.decodeString,
      ),
      directUser: pulumi.decodeOptionalInput(
        map['directUser'],
        pulumi.decodeBool,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeNumber,
      ),
      encodingMode: pulumi.decodeOptionalInput(
        map['encodingMode'],
        pulumi.decodeString,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        StreamInput.fromMap,
      ),
      liveInput: pulumi.decodeOptionalInput(
        map['liveInput'],
        pulumi.decodeString,
      ),
      maxDurationSeconds: pulumi.decodeOptionalInput(
        map['maxDurationSeconds'],
        pulumi.decodeInt,
      ),
      maxSizeBytes: pulumi.decodeOptionalInput(
        map['maxSizeBytes'],
        pulumi.decodeInt,
      ),
      meta: pulumi.decodeOptionalInput(map['meta'], pulumi.decodeString),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      playback: pulumi.decodeOptionalObjectInput(
        map['playback'],
        StreamPlayback.fromMap,
      ),
      preview: pulumi.decodeOptionalInput(map['preview'], pulumi.decodeString),
      previewStatus: pulumi.decodeOptionalInput(
        map['previewStatus'],
        pulumi.decodeString,
      ),
      publicDetails: pulumi.decodeOptionalObjectInput(
        map['publicDetails'],
        StreamPublicDetails.fromMap,
      ),
      readyToStream: pulumi.decodeOptionalInput(
        map['readyToStream'],
        pulumi.decodeBool,
      ),
      readyToStreamAt: pulumi.decodeOptionalInput(
        map['readyToStreamAt'],
        pulumi.decodeString,
      ),
      requireSignedUrls: pulumi.decodeOptionalInput(
        map['requireSignedUrls'],
        pulumi.decodeBool,
      ),
      scheduledDeletion: pulumi.decodeOptionalInput(
        map['scheduledDeletion'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        StreamStatus.fromMap,
      ),
      thumbnail: pulumi.decodeOptionalInput(
        map['thumbnail'],
        pulumi.decodeString,
      ),
      thumbnailTimestampPct: pulumi.decodeOptionalInput(
        map['thumbnailTimestampPct'],
        pulumi.decodeNumber,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      uploadExpiry: pulumi.decodeOptionalInput(
        map['uploadExpiry'],
        pulumi.decodeString,
      ),
      uploaded: pulumi.decodeOptionalInput(
        map['uploaded'],
        pulumi.decodeString,
      ),
      watermark: pulumi.decodeOptionalObjectInput(
        map['watermark'],
        StreamWatermark.fromMap,
      ),
    );
  }
}
