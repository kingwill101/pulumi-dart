// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acting_user_response.dart';
import 'version_response.dart';

/// A `Release` is a particular [collection of configurations and files](sites.versions) that is set to be public at a particular time.
class const ReleaseResponse({
  /// The deploy description when the release was created. The value can be up to 512 characters.
  required final pulumi.Input<String> message,

  /// The unique identifier for the release, in either of the following formats: - sites/SITE_ID/releases/RELEASE_ID - sites/SITE_ID/channels/CHANNEL_ID/releases/RELEASE_ID This name is provided in the response body when you call [`releases.create`](sites.releases/create) or [`channels.releases.create`](sites.channels.releases/create).
  required final pulumi.Input<String> name,

  /// The time at which the version is set to be public.
  required final pulumi.Input<String> releaseTime,

  /// Identifies the user who created the release.
  required final pulumi.Input<ActingUserResponse> releaseUser,

  /// Explains the reason for the release. Specify a value for this field only when creating a `SITE_DISABLE` type release.
  required final pulumi.Input<String> type,

  /// The configuration and content that was released.
  required final pulumi.Input<VersionResponse> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': message,
      'name': name,
      'releaseTime': releaseTime,
      'releaseUser':
          pulumi.Input.mapInputValue<ActingUserResponse, Map<String, dynamic>>(
            releaseUser,
            (value) => value.toMap(),
          ),
      'type': type,
      'version':
          pulumi.Input.mapInputValue<VersionResponse, Map<String, dynamic>>(
            version,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      releaseTime: pulumi.decodeInput(map['releaseTime'], pulumi.decodeString),
      releaseUser: pulumi.decodeObjectInput(
        map['releaseUser'],
        ActingUserResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeObjectInput(
        map['version'],
        VersionResponse.fromMap,
      ),
    );
  }
}
