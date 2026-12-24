// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serving_config.dart';

/// {@template pulumi_firebasehosting_v1beta1_version_args_doc}
/// The set of arguments for Version.
/// {@endtemplate}
/// {@macro pulumi_firebasehosting_v1beta1_version_args_doc}
class const VersionArgs({
  /// The configuration for the behavior of the site. This configuration exists in the [`firebase.json`](https://firebase.google.com/docs/cli/#the_firebasejson_file) file.
  final pulumi.Input<ServingConfig?>? config,

  /// The labels used for extra metadata and/or filtering.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The fully-qualified resource name for the version, in the format: sites/ SITE_ID/versions/VERSION_ID This name is provided in the response body when you call [`CreateVersion`](sites.versions/create).
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> siteId,

  /// The self-reported size of the version. This value is used for a pre-emptive quota check for legacy version uploads.
  final pulumi.Input<String?>? sizeBytes,

  /// A unique id for the new version. This is was only specified for legacy version creations, and should be blank.
  final pulumi.Input<String?>? versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            ServingConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'siteId': siteId,
      'sizeBytes': ?sizeBytes,
      'versionId': ?versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        ServingConfig.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      siteId: pulumi.decodeInput(map['siteId'], pulumi.decodeString),
      sizeBytes: pulumi.decodeOptionalInput(
        map['sizeBytes'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
    );
  }
}
