// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta.dart';
import 'named_resources_resources.dart';

/// {@template pulumi_resource_k8s_io_v1alpha2_resource_slice_resource_k8s_io_v1alpha2_args_doc}
/// The set of arguments for ResourceSlice.
/// {@endtemplate}
/// {@macro pulumi_resource_k8s_io_v1alpha2_resource_slice_resource_k8s_io_v1alpha2_args_doc}
class const ResourceSliceResourceK8sIoV1alpha2Args({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// DriverName identifies the DRA driver providing the capacity information. A field selector can be used to list only ResourceSlice objects with a certain driver name.
  required final pulumi.Input<String> driverName,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// Standard object metadata
  final pulumi.Input<ObjectMeta?>? metadata,

  /// NamedResources describes available resources using the named resources model.
  final pulumi.Input<NamedResourcesResources?>? namedResources,

  /// NodeName identifies the node which provides the resources if they are local to a node.
  ///
  /// A field selector can be used to list only ResourceSlice objects with a certain node name.
  final pulumi.Input<String?>? nodeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'driverName': driverName,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<ObjectMeta, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'namedResources':
          ?pulumi.Input.mapOptionalInputValue<
            NamedResourcesResources,
            Map<String, dynamic>
          >(namedResources, (value) => value.toMap()),
      'nodeName': ?nodeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      driverName: pulumi.decodeInput(map['driverName'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMeta.fromMap,
      ),
      namedResources: pulumi.decodeOptionalObjectInput(
        map['namedResources'],
        NamedResourcesResources.fromMap,
      ),
      nodeName: pulumi.decodeOptionalInput(
        map['nodeName'],
        pulumi.decodeString,
      ),
    );
  }
}
