// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_hosting_build_source.dart';

/// {@template pulumi_firebase_app_hosting_build_app_hosting_build_args_doc}
/// The set of arguments for AppHostingBuild.
/// {@endtemplate}
/// {@macro pulumi_firebase_app_hosting_build_app_hosting_build_args_doc}
class const AppHostingBuildArgs({
  /// Unstructured key value map that may be set by external tools to
  /// store and arbitrary metadata. They are not queryable and should be
  /// preserved when modifying objects.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// The ID of the Backend that this Build applies to
  required final pulumi.Input<String> backend,

  /// The user-specified ID of the build being created.
  required final pulumi.Input<String> buildId,

  /// Human-readable name. 63 character limit.
  final pulumi.Input<String?>? displayName,

  /// Unstructured key value map that can be used to organize and categorize
  /// objects.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the Backend that this Build applies to
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The source for the build.
  /// Structure is documented below.
  required final pulumi.Input<AppHostingBuildSource> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'backend': backend,
      'buildId': buildId,
      'displayName': ?displayName,
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'source':
          pulumi.Input.mapInputValue<
            AppHostingBuildSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      backend: pulumi.decodeInput(map['backend'], pulumi.decodeString),
      buildId: pulumi.decodeInput(map['buildId'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      source: pulumi.decodeObjectInput(
        map['source'],
        AppHostingBuildSource.fromMap,
      ),
    );
  }
}
