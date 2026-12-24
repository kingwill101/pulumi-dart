// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This is not supported or used by Cloud Run.
class const OwnerReferenceResponse({
  /// This is not supported or used by Cloud Run.
  required final pulumi.Input<String> apiVersion,

  /// This is not supported or used by Cloud Run.
  required final pulumi.Input<bool> blockOwnerDeletion,

  /// This is not supported or used by Cloud Run.
  required final pulumi.Input<bool> controller,

  /// This is not supported or used by Cloud Run.
  required final pulumi.Input<String> kind,

  /// This is not supported or used by Cloud Run.
  required final pulumi.Input<String> name,

  /// This is not supported or used by Cloud Run.
  required final pulumi.Input<String> uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': apiVersion,
      'blockOwnerDeletion': blockOwnerDeletion,
      'controller': controller,
      'kind': kind,
      'name': name,
      'uid': uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeInput(map['apiVersion'], pulumi.decodeString),
      blockOwnerDeletion: pulumi.decodeInput(
        map['blockOwnerDeletion'],
        pulumi.decodeBool,
      ),
      controller: pulumi.decodeInput(map['controller'], pulumi.decodeBool),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uid: pulumi.decodeInput(map['uid'], pulumi.decodeString),
    );
  }
}
