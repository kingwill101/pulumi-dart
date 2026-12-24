// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organization_filter.dart';
import 'get_organization_meta.dart';
import 'get_organization_parent.dart';
import 'get_organization_profile.dart';

/// Result data returned by getOrganization.
class const GetOrganizationResult({
  final String? createTime,
  final GetOrganizationFilter? filter,

  /// The ID of this resource.
  final String? id,
  final GetOrganizationMeta? meta,
  final String? name,
  final String? organizationId,
  final GetOrganizationParent? parent,
  final GetOrganizationProfile? profile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'meta': ?meta?.toMap(),
      'name': ?name,
      'organizationId': ?organizationId,
      'parent': ?parent?.toMap(),
      'profile': ?profile?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetOrganizationFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      meta: pulumi.decodeNullableObject(
        map['meta'],
        GetOrganizationMeta.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptional(
        map['organizationId'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeNullableObject(
        map['parent'],
        GetOrganizationParent.fromMap,
      ),
      profile: pulumi.decodeNullableObject(
        map['profile'],
        GetOrganizationProfile.fromMap,
      ),
    );
  }
}
