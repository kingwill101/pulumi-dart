// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta.dart';

/// {@template pulumi_apiextensions_k8s_io_custom_resource_patch_args_doc}
/// The set of arguments for CustomResourcePatch.
/// {@endtemplate}
/// {@macro pulumi_apiextensions_k8s_io_custom_resource_patch_args_doc}
class const CustomResourcePatchArgs({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  required final pulumi.Input<String> apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  required final pulumi.Input<String> kind,

  /// Standard object metadata; More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata.
  final pulumi.Input<ObjectMeta?>? metadata,

  /// This field is not an actual property. It is used to represent custom property names and their values that can be passed in addition to the other input properties.
  final pulumi.Input<Map<String, dynamic>?>? others,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': apiVersion,
      'kind': kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<ObjectMeta, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'others': ?others,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeInput(map['apiVersion'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMeta.fromMap,
      ),
      others: pulumi.decodeOptionalInput(
        map['others'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
