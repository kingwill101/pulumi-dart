// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_resource_filter.dart';

/// Result data returned by getShareResource.
class const GetShareResourceResult({
  /// Account identifier.
  final String? accountId,

  /// When the object was created.
  final String? created,
  final GetShareResourceFilter? filter,

  /// Share Resource identifier.
  final String? id,

  /// Resource Metadata.
  final String? meta,

  /// When the object was last modified.
  final String? modified,

  /// Account identifier.
  final String? resourceAccountId,

  /// Identifier assigned by the service that owns the shared resource.
  final String? resourceId,

  /// Resource Type.
  /// Available values: "custom-ruleset", "gateway-policy", "gateway-destination-ip", "gateway-block-page-settings", "gateway-extended-email-matching", "idp-federation-grant", "trust-grant".
  final String? resourceType,

  /// Resource Version.
  final int? resourceVersion,

  /// Share identifier tag.
  final String? shareId,

  /// Share Resource identifier.
  final String? shareResourceId,

  /// Resource Status.
  /// Available values: "active", "deleting", "deleted".
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'meta': ?meta,
      'modified': ?modified,
      'resourceAccountId': ?resourceAccountId,
      'resourceId': ?resourceId,
      'resourceType': ?resourceType,
      'resourceVersion': ?resourceVersion,
      'shareId': ?shareId,
      'shareResourceId': ?shareResourceId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetShareResourceFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      meta: pulumi.decodeOptional(map['meta'], pulumi.decodeString),
      modified: pulumi.decodeOptional(map['modified'], pulumi.decodeString),
      resourceAccountId: pulumi.decodeOptional(
        map['resourceAccountId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      resourceType: pulumi.decodeOptional(
        map['resourceType'],
        pulumi.decodeString,
      ),
      resourceVersion: pulumi.decodeOptional(
        map['resourceVersion'],
        pulumi.decodeInt,
      ),
      shareId: pulumi.decodeOptional(map['shareId'], pulumi.decodeString),
      shareResourceId: pulumi.decodeOptional(
        map['shareResourceId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
