// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta.dart';
import 'resource_claim_spec_resource_k8s_io_v1alpha3.dart';

/// ResourceClaimTemplateSpec contains the metadata and fields for a ResourceClaim.
class const ResourceClaimTemplateSpecResourceK8sIoV1alpha3({
  /// ObjectMeta may contain labels and annotations that will be copied into the PVC when creating it. No other fields are allowed and will be rejected during validation.
  final pulumi.Input<ObjectMeta?>? metadata,

  /// Spec for the ResourceClaim. The entire content is copied unchanged into the ResourceClaim that gets created from this template. The same fields as in a ResourceClaim are also valid here.
  required final pulumi.Input<ResourceClaimSpecResourceK8sIoV1alpha3> spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<ObjectMeta, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'spec':
          pulumi.Input.mapInputValue<
            ResourceClaimSpecResourceK8sIoV1alpha3,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMeta.fromMap,
      ),
      spec: pulumi.decodeObjectInput(
        map['spec'],
        ResourceClaimSpecResourceK8sIoV1alpha3.fromMap,
      ),
    );
  }
}
