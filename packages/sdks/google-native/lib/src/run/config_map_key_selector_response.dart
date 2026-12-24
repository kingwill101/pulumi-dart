// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_object_reference_response.dart';

/// Not supported by Cloud Run.
class const ConfigMapKeySelectorResponse({
  /// Not supported by Cloud Run.
  required final pulumi.Input<String> key,

  /// Not supported by Cloud Run.
  required final pulumi.Input<LocalObjectReferenceResponse>
  localObjectReference,

  /// Not supported by Cloud Run.
  required final pulumi.Input<String> name,

  /// Not supported by Cloud Run.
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
