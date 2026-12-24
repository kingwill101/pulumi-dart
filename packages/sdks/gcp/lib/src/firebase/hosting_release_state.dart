// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HostingRelease resources.
class const HostingReleaseState({
  /// The ID of the channel to which the release belongs. If not provided, the release will
  /// belong to the default "live" channel
  final pulumi.Input<String?>? channelId,

  /// The deploy description when the release was created. The value can be up to 512 characters.
  final pulumi.Input<String?>? message,

  /// The unique identifier for the release, in either of the following formats:
  /// sites/SITE_ID/releases/RELEASE_ID
  /// sites/SITE_ID/channels/CHANNEL_ID/releases/RELEASE_ID
  final pulumi.Input<String?>? name,

  /// The unique identifier for the Release.
  final pulumi.Input<String?>? releaseId,

  /// Required. The ID of the site to which the release belongs.
  final pulumi.Input<String?>? siteId,

  /// The type of the release; indicates what happened to the content of the site. There is no need to specify
  /// `DEPLOY` or `ROLLBACK` type if a `versionName` is provided.
  /// DEPLOY: A version was uploaded to Firebase Hosting and released. Output only.
  /// ROLLBACK: The release points back to a previously deployed version. Output only.
  /// SITE_DISABLE: The release prevents the site from serving content. Firebase Hosting acts as if the site never existed
  /// Possible values are: `DEPLOY`, `ROLLBACK`, `SITE_DISABLE`.
  final pulumi.Input<String?>? type,

  /// The unique identifier for a version, in the format: sites/SITE_ID/versions/VERSION_ID.
  /// The content of the version specified will be actively displayed on the appropriate URL.
  /// The Version must belong to the same site as in the `siteId`.
  /// This parameter must be empty if the `type` of the release is `SITE_DISABLE`.
  final pulumi.Input<String?>? versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelId': ?channelId,
      'message': ?message,
      'name': ?name,
      'releaseId': ?releaseId,
      'siteId': ?siteId,
      'type': ?type,
      'versionName': ?versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelId: pulumi.decodeOptionalInput(
        map['channelId'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      releaseId: pulumi.decodeOptionalInput(
        map['releaseId'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeOptionalInput(map['siteId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      versionName: pulumi.decodeOptionalInput(
        map['versionName'],
        pulumi.decodeString,
      ),
    );
  }
}
