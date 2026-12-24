// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_object_reference_response.dart';

/// Not supported by Cloud Run. ConfigMapEnvSource selects a ConfigMap to populate the environment variables with. The contents of the target ConfigMap's Data field will represent the key-value pairs as environment variables.
class const ConfigMapEnvSourceResponse({
  /// This field should not be used directly as it is meant to be inlined directly into the message. Use the "name" field instead.
  required final pulumi.Input<LocalObjectReferenceResponse>
  localObjectReference,

  /// The ConfigMap to select from.
  required final pulumi.Input<String> name,

  /// Specify whether the ConfigMap must be defined.
  required final pulumi.Input<bool> optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      localObjectReference: pulumi.decodeObjectInput(
        map['localObjectReference'],
        LocalObjectReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      optional: pulumi.decodeInput(map['optional'], pulumi.decodeBool),
    );
  }
}
