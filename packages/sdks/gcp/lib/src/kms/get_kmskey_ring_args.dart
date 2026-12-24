// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kms_get_kmskey_ring_get_kmskey_ring_args_doc}
/// Arguments for getKMSKeyRing.
/// {@endtemplate}
/// {@macro pulumi_kms_get_kmskey_ring_get_kmskey_ring_args_doc}
class const GetKMSKeyRingArgs({
  /// The Google Cloud Platform location for the KeyRing.
  /// A full list of valid locations can be found by running `gcloud kms locations list`.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// The KeyRing's name.
  /// A KeyRing name must exist within the provided location and match the regular expression `[a-zA-Z0-9_-]{1,63}`
  required final pulumi.Input<String> name,

  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'name': name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
