// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organizations_containing.dart';
import 'get_organizations_member.dart';
import 'get_organizations_name.dart';
import 'get_organizations_parent.dart';
import 'get_organizations_result.dart';

/// Result data returned by getOrganizations.
class const GetOrganizationsInvokeResult({
  final GetOrganizationsContaining? containing,

  /// Sort direction for the `orderBy` field. Defaults to `asc` when `orderBy` is
  /// specified.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Only return organizations with the specified IDs (ex. id=foo&id=bar). Send multiple elements
  /// by repeating the query value.
  final List<String>? ids,

  /// Max items to fetch, default: 1000
  final int? maxItems,
  final GetOrganizationsMember? member,
  final GetOrganizationsName? name,

  /// Field to order results by. Currently supported values: `name`.
  /// When not specified, results are ordered by hierarchy.
  /// Available values: "name".
  final String? orderBy,

  /// The amount of items to return. Defaults to 10.
  final int? pageSize,

  /// An opaque token returned from the last list response that when
  /// provided will retrieve the next page.
  final String? pageToken,
  final GetOrganizationsParent? parent,
  final List<GetOrganizationsResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containing': ?containing?.toMap(),
      'direction': ?direction,
      'ids': ?ids,
      'maxItems': ?maxItems,
      'member': ?member?.toMap(),
      'name': ?name?.toMap(),
      'orderBy': ?orderBy,
      'pageSize': ?pageSize,
      'pageToken': ?pageToken,
      'parent': ?parent?.toMap(),
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetOrganizationsResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containing: pulumi.decodeNullableObject(
        map['containing'],
        GetOrganizationsContaining.fromMap,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      member: pulumi.decodeNullableObject(
        map['member'],
        GetOrganizationsMember.fromMap,
      ),
      name: pulumi.decodeNullableObject(
        map['name'],
        GetOrganizationsName.fromMap,
      ),
      orderBy: pulumi.decodeOptional(map['orderBy'], pulumi.decodeString),
      pageSize: pulumi.decodeOptional(map['pageSize'], pulumi.decodeInt),
      pageToken: pulumi.decodeOptional(map['pageToken'], pulumi.decodeString),
      parent: pulumi.decodeNullableObject(
        map['parent'],
        GetOrganizationsParent.fromMap,
      ),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetOrganizationsResult.fromMap),
      ),
    );
  }
}
