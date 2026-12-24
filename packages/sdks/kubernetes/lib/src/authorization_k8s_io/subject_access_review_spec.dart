// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'non_resource_attributes.dart';
import 'resource_attributes.dart';

/// SubjectAccessReviewSpec is a description of the access request.  Exactly one of resourceAttributes and nonResourceAttributes must be set
class const SubjectAccessReviewSpec({
  /// extra corresponds to the user.Info.GetExtra() method from the authenticator.  Since that is input to the authorizer it needs a reflection here.
  final pulumi.Input<Map<String, List<String>>?>? extra,

  /// groups is the groups you're testing for.
  final pulumi.Input<List<String>?>? groups,

  /// nonResourceAttributes describes information for a non-resource access request
  final pulumi.Input<NonResourceAttributes?>? nonResourceAttributes,

  /// resourceAttributes describes information for a resource access request
  final pulumi.Input<ResourceAttributes?>? resourceAttributes,

  /// uid information about the requesting user.
  final pulumi.Input<String?>? uid,

  /// user is the user you're testing for. If you specify "User" but not "Groups", then is it interpreted as "What if User were not a member of any groups
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extra': ?extra,
      'groups': ?groups,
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
      'uid': ?uid,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extra: pulumi.decodeOptionalInput(
        map['extra'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nonResourceAttributes: pulumi.decodeOptionalObjectInput(
        map['nonResourceAttributes'],
        NonResourceAttributes.fromMap,
      ),
      resourceAttributes: pulumi.decodeOptionalObjectInput(
        map['resourceAttributes'],
        ResourceAttributes.fromMap,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
