// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_parent.dart';
import 'organization_profile.dart';

/// {@template pulumi_index_organization_organization_args_doc}
/// The set of arguments for Organization.
/// {@endtemplate}
/// {@macro pulumi_index_organization_organization_args_doc}
class const OrganizationArgs({
  /// The Organization name, limited to 65 UTF-8 bytes.
  required final pulumi.Input<String> name,
  final pulumi.Input<OrganizationParent?>? parent,

  /// The current parent Organization ID. A different value is rejected; this endpoint cannot move an Organization.
  final pulumi.Input<String?>? parentId,

  /// Optional profile fields, each limited to 1,000 UTF-8 bytes. An empty profile is ignored.
  final pulumi.Input<OrganizationProfile?>? profile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parent':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationParent,
            Map<String, dynamic>
          >(parent, (value) => value.toMap()),
      'parentId': ?parentId,
      'profile':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationProfile,
            Map<String, dynamic>
          >(profile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptionalObjectInput(
        map['parent'],
        OrganizationParent.fromMap,
      ),
      parentId: pulumi.decodeOptionalInput(
        map['parentId'],
        pulumi.decodeString,
      ),
      profile: pulumi.decodeOptionalObjectInput(
        map['profile'],
        OrganizationProfile.fromMap,
      ),
    );
  }
}
