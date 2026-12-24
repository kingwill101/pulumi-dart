// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_public_details.dart';

/// {@template pulumi_index_stream_stream_args_doc}
/// The set of arguments for Stream.
/// {@endtemplate}
/// {@macro pulumi_index_stream_stream_args_doc}
class const StreamArgs({
  /// The account identifier tag.
  required final pulumi.Input<String> accountId,

  /// Lists the origins allowed to display the video. Enter allowed origin domains in an array and use `*` for wildcard subdomains. Empty arrays allow the video to be viewed on any origin.
  final pulumi.Input<List<String>?>? allowedOrigins,

  /// A user-defined identifier for the media creator.
  final pulumi.Input<String?>? creator,

  /// Provisions a URL to let your end users upload videos directly to Cloudflare Stream without exposing your API token to clients.
  final pulumi.Input<bool?>? directUser,

  /// A Cloudflare-generated unique identifier for a media item.
  final pulumi.Input<String?>? identifier,

  /// The maximum duration in seconds for a video upload. Can be set for a video that is not yet uploaded to limit its duration. Uploads that exceed the specified duration will fail during processing. A value of `-1` means the value is unknown.
  final pulumi.Input<int?>? maxDurationSeconds,

  /// A user modifiable key-value store used to reference other systems of record for managing videos.
  final pulumi.Input<String?>? meta,

  /// Public details for the video including title, share link, channel link, and logo.
  final pulumi.Input<StreamPublicDetails?>? publicDetails,

  /// Indicates whether the video can be a accessed using the UID. When set to `true`, a signed token must be generated with a signing key to view the video.
  final pulumi.Input<bool?>? requireSignedUrls,

  /// Indicates the date and time at which the video will be deleted. Omit the field to indicate no change, or include with a `null` value to remove an existing scheduled deletion. If specified, must be at least 30 days from upload time.
  final pulumi.Input<String?>? scheduledDeletion,

  /// The timestamp for a thumbnail image calculated as a percentage value of the video's duration. To convert from a second-wise timestamp to a percentage, divide the desired timestamp by the total duration of the video.  If this value is not set, the default thumbnail image is taken from 0s of the video.
  final pulumi.Input<double?>? thumbnailTimestampPct,

  /// The unique identifier for the video. Can be used to verify the video being updated.
  final pulumi.Input<String?>? uid,

  /// The date and time when the video upload URL is no longer valid for direct user uploads.
  final pulumi.Input<String?>? uploadExpiry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'allowedOrigins': ?allowedOrigins,
      'creator': ?creator,
      'directUser': ?directUser,
      'identifier': ?identifier,
      'maxDurationSeconds': ?maxDurationSeconds,
      'meta': ?meta,
      'publicDetails':
          ?pulumi.Input.mapOptionalInputValue<
            StreamPublicDetails,
            Map<String, dynamic>
          >(publicDetails, (value) => value.toMap()),
      'requireSignedUrls': ?requireSignedUrls,
      'scheduledDeletion': ?scheduledDeletion,
      'thumbnailTimestampPct': ?thumbnailTimestampPct,
      'uid': ?uid,
      'uploadExpiry': ?uploadExpiry,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      allowedOrigins: pulumi.decodeOptionalInput(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      creator: pulumi.decodeOptionalInput(map['creator'], pulumi.decodeString),
      directUser: pulumi.decodeOptionalInput(
        map['directUser'],
        pulumi.decodeBool,
      ),
      identifier: pulumi.decodeOptionalInput(
        map['identifier'],
        pulumi.decodeString,
      ),
      maxDurationSeconds: pulumi.decodeOptionalInput(
        map['maxDurationSeconds'],
        pulumi.decodeInt,
      ),
      meta: pulumi.decodeOptionalInput(map['meta'], pulumi.decodeString),
      publicDetails: pulumi.decodeOptionalObjectInput(
        map['publicDetails'],
        StreamPublicDetails.fromMap,
      ),
      requireSignedUrls: pulumi.decodeOptionalInput(
        map['requireSignedUrls'],
        pulumi.decodeBool,
      ),
      scheduledDeletion: pulumi.decodeOptionalInput(
        map['scheduledDeletion'],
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
    );
  }
}
