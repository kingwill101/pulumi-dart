// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apigroup.dart';

/// APIGroupList is a list of APIGroup, to allow clients to discover the API at /apis.
class const APIGroupList({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// groups is a list of APIGroup.
  required final pulumi.Input<List<APIGroup>> groups,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'groups':
          pulumi
              .Input.mapInputValue<List<APIGroup>, List<Map<String, dynamic>>>(
            groups,
            (value) => pulumi.Input.encodeList<APIGroup, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'kind': ?kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeObjectList(value, APIGroup.fromMap),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
    );
  }
}
