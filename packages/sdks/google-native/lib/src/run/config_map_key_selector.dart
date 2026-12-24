// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_object_reference.dart';

/// Not supported by Cloud Run.
class const ConfigMapKeySelector({
  /// Not supported by Cloud Run.
  required final pulumi.Input<String> key,

  /// Not supported by Cloud Run.
  final pulumi.Input<LocalObjectReference?>? localObjectReference,

  /// Not supported by Cloud Run.
  required final pulumi.Input<String> name,

  /// Not supported by Cloud Run.
  final pulumi.Input<bool?>? optional,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'localObjectReference':
          ?pulumi.Input.mapOptionalInputValue<
            LocalObjectReference,
            Map<String, dynamic>
          >(localObjectReference, (value) => value.toMap()),
      'name': name,
      'optional': ?optional,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      localObjectReference: pulumi.decodeOptionalObjectInput(
        map['localObjectReference'],
        LocalObjectReference.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      optional: pulumi.decodeOptionalInput(map['optional'], pulumi.decodeBool),
    );
  }
}
