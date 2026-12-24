// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_composer_get_image_versions_get_image_versions_args_doc}
/// Arguments for getImageVersions.
/// {@endtemplate}
/// {@macro pulumi_composer_get_image_versions_get_image_versions_args_doc}
class const GetImageVersionsArgs({
  /// The ID of the project to list versions in.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The location to list versions in.
  /// If it is not provider, the provider region is used.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'project': ?project, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
