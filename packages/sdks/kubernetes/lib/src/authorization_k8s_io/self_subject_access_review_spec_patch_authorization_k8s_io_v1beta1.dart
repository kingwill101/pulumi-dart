// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'non_resource_attributes_patch_authorization_k8s_io_v1beta1.dart';
import 'resource_attributes_patch_authorization_k8s_io_v1beta1.dart';

/// SelfSubjectAccessReviewSpec is a description of the access request.  Exactly one of ResourceAuthorizationAttributes and NonResourceAuthorizationAttributes must be set
class const SelfSubjectAccessReviewSpecPatchAuthorizationK8sIoV1beta1({
  /// NonResourceAttributes describes information for a non-resource access request
  final pulumi.Input<NonResourceAttributesPatchAuthorizationK8sIoV1beta1?>?
  nonResourceAttributes,

  /// ResourceAuthorizationAttributes describes information for a resource access request
  final pulumi.Input<ResourceAttributesPatchAuthorizationK8sIoV1beta1?>?
  resourceAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonResourceAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            NonResourceAttributesPatchAuthorizationK8sIoV1beta1,
            Map<String, dynamic>
          >(nonResourceAttributes, (value) => value.toMap()),
      'resourceAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceAttributesPatchAuthorizationK8sIoV1beta1,
            Map<String, dynamic>
          >(resourceAttributes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonResourceAttributes: pulumi.decodeOptionalObjectInput(
        map['nonResourceAttributes'],
        NonResourceAttributesPatchAuthorizationK8sIoV1beta1.fromMap,
      ),
      resourceAttributes: pulumi.decodeOptionalObjectInput(
        map['resourceAttributes'],
        ResourceAttributesPatchAuthorizationK8sIoV1beta1.fromMap,
      ),
    );
  }
}
