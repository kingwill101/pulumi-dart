// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_object_reference_response.dart';

/// SecretKeySelector selects a key of a Secret.
class const SecretKeySelectorResponse({
  /// A Cloud Secret Manager secret version. Must be 'latest' for the latest version, an integer for a specific version, or a version alias. The key of the secret to select from. Must be a valid secret key.
  required final pulumi.Input<String> key,

  /// This field should not be used directly as it is meant to be inlined directly into the message. Use the "name" field instead.
  required final pulumi.Input<LocalObjectReferenceResponse>
  localObjectReference,

  /// The name of the secret in Cloud Secret Manager. By default, the secret is assumed to be in the same project. If the secret is in another project, you must define an alias. An alias definition has the form: :projects//secrets/. If multiple alias definitions are needed, they must be separated by commas. The alias definitions must be set on the run.googleapis.com/secrets annotation. The name of the secret in the pod's namespace to select from.
  required final pulumi.Input<String> name,

  /// Specify whether the Secret or its key must be defined.
  required final pulumi.Input<bool> optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'localObjectReference':
          pulumi.Input.mapInputValue<
            LocalObjectReferenceResponse,
            Map<String, dynamic>
          >(localObjectReference, (value) => value.toMap()),
      'name': name,
      'optional': optional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      localObjectReference: pulumi.decodeObjectInput(
        map['localObjectReference'],
        LocalObjectReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      optional: pulumi.decodeInput(map['optional'], pulumi.decodeBool),
    );
  }
}
