// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acting_user_response.dart';
import 'version_response.dart';

/// Result data returned by getRelease.
class const GetReleaseResult({
  /// The deploy description when the release was created. The value can be up to 512 characters.
  final String? message,

  /// The unique identifier for the release, in either of the following formats: - sites/SITE_ID/releases/RELEASE_ID - sites/SITE_ID/channels/CHANNEL_ID/releases/RELEASE_ID This name is provided in the response body when you call [`releases.create`](sites.releases/create) or [`channels.releases.create`](sites.channels.releases/create).
  final String? name,

  /// The time at which the version is set to be public.
  final String? releaseTime,

  /// Identifies the user who created the release.
  final ActingUserResponse? releaseUser,

  /// Explains the reason for the release. Specify a value for this field only when creating a `SITE_DISABLE` type release.
  final String? type,

  /// The configuration and content that was released.
  final VersionResponse? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': ?message,
      'name': ?name,
      'releaseTime': ?releaseTime,
      'releaseUser': ?releaseUser?.toMap(),
      'type': ?type,
      'version': ?version?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptional(map['message'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      releaseTime: pulumi.decodeOptional(
        map['releaseTime'],
        pulumi.decodeString,
      ),
      releaseUser: pulumi.decodeNullableObject(
        map['releaseUser'],
        ActingUserResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeNullableObject(
        map['version'],
        VersionResponse.fromMap,
      ),
    );
  }
}
