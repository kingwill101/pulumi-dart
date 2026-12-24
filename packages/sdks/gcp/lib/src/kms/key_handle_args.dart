// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_key_handle_key_handle_args_doc}
/// The set of arguments for KeyHandle.
/// {@endtemplate}
/// {@macro pulumi_kms_key_handle_key_handle_args_doc}
class const KeyHandleArgs({
  /// The location for the KeyHandle.
  /// A full list of valid locations can be found by running `gcloud kms locations list`.
  required final pulumi.Input<String> location,

  /// The resource name for the KeyHandle.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Selector of the resource type where we want to protect resources.
  /// For example, `storage.googleapis.com/Bucket`.
  required final pulumi.Input<String> resourceTypeSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'name': ?name,
      'project': ?project,
      'resourceTypeSelector': resourceTypeSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceTypeSelector: pulumi.decodeInput(
        map['resourceTypeSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
