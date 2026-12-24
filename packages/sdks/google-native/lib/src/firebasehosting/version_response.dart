// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'acting_user_response.dart';
import 'serving_config_response.dart';

/// A `Version` is a configuration and a collection of static files which determine how a site is displayed.
class const VersionResponse({
  /// The configuration for the behavior of the site. This configuration exists in the [`firebase.json`](https://firebase.google.com/docs/cli/#the_firebasejson_file) file.
  required final pulumi.Input<ServingConfigResponse> config,

  /// The time at which the version was created.
  required final pulumi.Input<String> createTime,

  /// Identifies the user who created the version.
  required final pulumi.Input<ActingUserResponse> createUser,

  /// The time at which the version was `DELETED`.
  required final pulumi.Input<String> deleteTime,

  /// Identifies the user who `DELETED` the version.
  required final pulumi.Input<ActingUserResponse> deleteUser,

  /// The total number of files associated with the version. This value is calculated after a version is `FINALIZED`.
  required final pulumi.Input<String> fileCount,

  /// The time at which the version was `FINALIZED`.
  required final pulumi.Input<String> finalizeTime,

  /// Identifies the user who `FINALIZED` the version.
  required final pulumi.Input<ActingUserResponse> finalizeUser,

  /// The labels used for extra metadata and/or filtering.
  required final pulumi.Input<Map<String, String>> labels,

  /// The fully-qualified resource name for the version, in the format: sites/ SITE_ID/versions/VERSION_ID This name is provided in the response body when you call [`CreateVersion`](sites.versions/create).
  required final pulumi.Input<String> name,

  /// The deploy status of the version. For a successful deploy, call [`CreateVersion`](sites.versions/create) to make a new version (`CREATED` status), [upload all desired files](sites.versions/populateFiles) to the version, then [update](sites.versions/patch) the version to the `FINALIZED` status. Note that if you leave the version in the `CREATED` state for more than 12 hours, the system will automatically mark the version as `ABANDONED`. You can also change the status of a version to `DELETED` by calling [`DeleteVersion`](sites.versions/delete).
  required final pulumi.Input<String> status,

  /// The total stored bytesize of the version. This value is calculated after a version is `FINALIZED`.
  required final pulumi.Input<String> versionBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            ServingConfigResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'createTime': createTime,
      'createUser':
          pulumi.Input.mapInputValue<ActingUserResponse, Map<String, dynamic>>(
            createUser,
            (value) => value.toMap(),
          ),
      'deleteTime': deleteTime,
      'deleteUser':
          pulumi.Input.mapInputValue<ActingUserResponse, Map<String, dynamic>>(
            deleteUser,
            (value) => value.toMap(),
          ),
      'fileCount': fileCount,
      'finalizeTime': finalizeTime,
      'finalizeUser':
          pulumi.Input.mapInputValue<ActingUserResponse, Map<String, dynamic>>(
            finalizeUser,
            (value) => value.toMap(),
          ),
      'labels': labels,
      'name': name,
      'status': status,
      'versionBytes': versionBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        ServingConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      createUser: pulumi.decodeObjectInput(
        map['createUser'],
        ActingUserResponse.fromMap,
      ),
      deleteTime: pulumi.decodeInput(map['deleteTime'], pulumi.decodeString),
      deleteUser: pulumi.decodeObjectInput(
        map['deleteUser'],
        ActingUserResponse.fromMap,
      ),
      fileCount: pulumi.decodeInput(map['fileCount'], pulumi.decodeString),
      finalizeTime: pulumi.decodeInput(
        map['finalizeTime'],
        pulumi.decodeString,
      ),
      finalizeUser: pulumi.decodeObjectInput(
        map['finalizeUser'],
        ActingUserResponse.fromMap,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      versionBytes: pulumi.decodeInput(
        map['versionBytes'],
        pulumi.decodeString,
      ),
    );
  }
}
