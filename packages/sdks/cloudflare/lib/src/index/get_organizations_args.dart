// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organizations_containing.dart';
import 'get_organizations_member.dart';
import 'get_organizations_name.dart';
import 'get_organizations_parent.dart';

/// {@template pulumi_index_get_organizations_get_organizations_args_doc}
/// Arguments for getOrganizations.
/// {@endtemplate}
/// {@macro pulumi_index_get_organizations_get_organizations_args_doc}
class const GetOrganizationsArgs({
  final pulumi.Input<GetOrganizationsContaining?>? containing,

  /// Sort direction for the `orderBy` field. Defaults to `asc` when `orderBy` is
  /// specified.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Only return organizations with the specified IDs (ex. id=foo&id=bar). Send multiple elements
  /// by repeating the query value.
  final pulumi.Input<List<String>?>? ids,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
  final pulumi.Input<GetOrganizationsMember?>? member,
  final pulumi.Input<GetOrganizationsName?>? name,

  /// Field to order results by. Currently supported values: `name`.
  /// When not specified, results are ordered by hierarchy.
  /// Available values: "name".
  final pulumi.Input<String?>? orderBy,

  /// The amount of items to return. Defaults to 10.
  final pulumi.Input<int?>? pageSize,

  /// An opaque token returned from the last list response that when
  /// provided will retrieve the next page.
  final pulumi.Input<String?>? pageToken,
  final pulumi.Input<GetOrganizationsParent?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containing':
          ?pulumi.Input.mapOptionalInputValue<
            GetOrganizationsContaining,
            Map<String, dynamic>
          >(containing, (value) => value.toMap()),
      'direction': ?direction,
      'ids': ?ids,
      'maxItems': ?maxItems,
      'member':
          ?pulumi.Input.mapOptionalInputValue<
            GetOrganizationsMember,
            Map<String, dynamic>
          >(member, (value) => value.toMap()),
      'name':
          ?pulumi.Input.mapOptionalInputValue<
            GetOrganizationsName,
            Map<String, dynamic>
          >(name, (value) => value.toMap()),
      'orderBy': ?orderBy,
      'pageSize': ?pageSize,
      'pageToken': ?pageToken,
      'parent':
          ?pulumi.Input.mapOptionalInputValue<
            GetOrganizationsParent,
            Map<String, dynamic>
          >(parent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containing: pulumi.decodeOptionalObjectInput(
        map['containing'],
        GetOrganizationsContaining.fromMap,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      ids: pulumi.decodeOptionalInput(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      member: pulumi.decodeOptionalObjectInput(
        map['member'],
        GetOrganizationsMember.fromMap,
      ),
      name: pulumi.decodeOptionalObjectInput(
        map['name'],
        GetOrganizationsName.fromMap,
      ),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      pageSize: pulumi.decodeOptionalInput(map['pageSize'], pulumi.decodeInt),
      pageToken: pulumi.decodeOptionalInput(
        map['pageToken'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalObjectInput(
        map['parent'],
        GetOrganizationsParent.fromMap,
      ),
    );
  }
}
