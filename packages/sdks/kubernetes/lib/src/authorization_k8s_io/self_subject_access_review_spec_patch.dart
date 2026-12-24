// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'non_resource_attributes_patch.dart';
import 'resource_attributes_patch.dart';

/// SelfSubjectAccessReviewSpec is a description of the access request.  Exactly one of resourceAttributes and nonResourceAttributes must be set
class const SelfSubjectAccessReviewSpecPatch({
  /// nonResourceAttributes describes information for a non-resource access request
  final pulumi.Input<NonResourceAttributesPatch?>? nonResourceAttributes,

  /// resourceAttributes describes information for a resource access request
  final pulumi.Input<ResourceAttributesPatch?>? resourceAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonResourceAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            NonResourceAttributesPatch,
            Map<String, dynamic>
          >(nonResourceAttributes, (value) => value.toMap()),
      'resourceAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceAttributesPatch,
            Map<String, dynamic>
          >(resourceAttributes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonResourceAttributes: pulumi.decodeOptionalObjectInput(
        map['nonResourceAttributes'],
        NonResourceAttributesPatch.fromMap,
      ),
      resourceAttributes: pulumi.decodeOptionalObjectInput(
        map['resourceAttributes'],
        ResourceAttributesPatch.fromMap,
      ),
    );
  }
}
