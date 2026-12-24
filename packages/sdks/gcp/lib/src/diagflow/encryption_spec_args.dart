// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_spec_encryption_spec.dart';

/// {@template pulumi_diagflow_encryption_spec_encryption_spec_args_doc}
/// The set of arguments for EncryptionSpec.
/// {@endtemplate}
/// {@macro pulumi_diagflow_encryption_spec_encryption_spec_args_doc}
class const EncryptionSpecArgs({
  /// A nested object resource.
  /// Structure is documented below.
  required final pulumi.Input<EncryptionSpecEncryptionSpec> encryptionSpec,

  /// The location in which the encryptionSpec is to be initialized.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionSpec':
          pulumi.Input.mapInputValue<
            EncryptionSpecEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionSpec: pulumi.decodeObjectInput(
        map['encryptionSpec'],
        EncryptionSpecEncryptionSpec.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
