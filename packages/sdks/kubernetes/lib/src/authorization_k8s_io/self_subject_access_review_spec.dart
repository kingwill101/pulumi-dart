// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'non_resource_attributes.dart';
import 'resource_attributes.dart';

/// SelfSubjectAccessReviewSpec is a description of the access request.  Exactly one of resourceAttributes and nonResourceAttributes must be set
class const SelfSubjectAccessReviewSpec({
  /// nonResourceAttributes describes information for a non-resource access request
  final pulumi.Input<NonResourceAttributes?>? nonResourceAttributes,

  /// resourceAttributes describes information for a resource access request
  final pulumi.Input<ResourceAttributes?>? resourceAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nonResourceAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            NonResourceAttributes,
            Map<String, dynamic>
          >(nonResourceAttributes, (value) => value.toMap()),
      'resourceAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceAttributes,
            Map<String, dynamic>
          >(resourceAttributes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nonResourceAttributes: pulumi.decodeOptionalObjectInput(
        map['nonResourceAttributes'],
        NonResourceAttributes.fromMap,
      ),
      resourceAttributes: pulumi.decodeOptionalObjectInput(
        map['resourceAttributes'],
        ResourceAttributes.fromMap,
      ),
    );
  }
}
