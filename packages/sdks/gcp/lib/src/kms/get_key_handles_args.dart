// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_key_handles_get_key_handles_args_doc}
/// Arguments for getKeyHandles.
/// {@endtemplate}
/// {@macro pulumi_kms_get_key_handles_get_key_handles_args_doc}
class const GetKeyHandlesArgs({
  /// The Google Cloud Platform location for the KeyHandle.
  /// A full list of valid locations can be found by running `gcloud kms locations list`.
  required final pulumi.Input<String> location,

  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The resource type by which to filter KeyHandle e.g. {SERVICE}.googleapis.com/{TYPE}. See documentation for supported resource types.
  ///
  /// - - -
  required final pulumi.Input<String> resourceTypeSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'resourceTypeSelector': resourceTypeSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceTypeSelector: pulumi.decodeInput(
        map['resourceTypeSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
