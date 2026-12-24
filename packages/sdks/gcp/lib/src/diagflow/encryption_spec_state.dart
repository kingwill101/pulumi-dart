// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_spec_encryption_spec.dart';

/// Input properties used for looking up and filtering EncryptionSpec resources.
class const EncryptionSpecState({
  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<EncryptionSpecEncryptionSpec?>? encryptionSpec,

  /// The location in which the encryptionSpec is to be initialized.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionSpecEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        EncryptionSpecEncryptionSpec.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
