// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acting_user_response.dart';
import 'serving_config_response.dart';

/// Result data returned by getVersion.
class const GetVersionResult({
  /// The configuration for the behavior of the site. This configuration exists in the [`firebase.json`](https://firebase.google.com/docs/cli/#the_firebasejson_file) file.
  final ServingConfigResponse? config,

  /// The time at which the version was created.
  final String? createTime,

  /// Identifies the user who created the version.
  final ActingUserResponse? createUser,

  /// The time at which the version was `DELETED`.
  final String? deleteTime,

  /// Identifies the user who `DELETED` the version.
  final ActingUserResponse? deleteUser,

  /// The total number of files associated with the version. This value is calculated after a version is `FINALIZED`.
  final String? fileCount,

  /// The time at which the version was `FINALIZED`.
  final String? finalizeTime,

  /// Identifies the user who `FINALIZED` the version.
  final ActingUserResponse? finalizeUser,

  /// The labels used for extra metadata and/or filtering.
  final Map<String, String>? labels,

  /// The fully-qualified resource name for the version, in the format: sites/ SITE_ID/versions/VERSION_ID This name is provided in the response body when you call [`CreateVersion`](sites.versions/create).
  final String? name,

  /// The deploy status of the version. For a successful deploy, call [`CreateVersion`](sites.versions/create) to make a new version (`CREATED` status), [upload all desired files](sites.versions/populateFiles) to the version, then [update](sites.versions/patch) the version to the `FINALIZED` status. Note that if you leave the version in the `CREATED` state for more than 12 hours, the system will automatically mark the version as `ABANDONED`. You can also change the status of a version to `DELETED` by calling [`DeleteVersion`](sites.versions/delete).
  final String? status,

  /// The total stored bytesize of the version. This value is calculated after a version is `FINALIZED`.
  final String? versionBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config': ?config?.toMap(),
      'createTime': ?createTime,
      'createUser': ?createUser?.toMap(),
      'deleteTime': ?deleteTime,
      'deleteUser': ?deleteUser?.toMap(),
      'fileCount': ?fileCount,
      'finalizeTime': ?finalizeTime,
      'finalizeUser': ?finalizeUser?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'status': ?status,
      'versionBytes': ?versionBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeNullableObject(
        map['config'],
        ServingConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      createUser: pulumi.decodeNullableObject(
        map['createUser'],
        ActingUserResponse.fromMap,
      ),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      deleteUser: pulumi.decodeNullableObject(
        map['deleteUser'],
        ActingUserResponse.fromMap,
      ),
      fileCount: pulumi.decodeOptional(map['fileCount'], pulumi.decodeString),
      finalizeTime: pulumi.decodeOptional(
        map['finalizeTime'],
        pulumi.decodeString,
      ),
      finalizeUser: pulumi.decodeNullableObject(
        map['finalizeUser'],
        ActingUserResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      versionBytes: pulumi.decodeOptional(
        map['versionBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
