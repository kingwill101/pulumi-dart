// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organization_filter_containing.dart';
import 'get_organization_filter_member.dart';
import 'get_organization_filter_name.dart';
import 'get_organization_filter_parent.dart';

class const GetOrganizationFilter({
  final pulumi.Input<GetOrganizationFilterContaining?>? containing,

  /// Sort direction for the `orderBy` field. Defaults to `asc` when `orderBy` is
  /// specified.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Only return organizations with the specified IDs (ex. id=foo&id=bar). Send multiple elements
  /// by repeating the query value.
  final pulumi.Input<List<String>?>? ids,
  final pulumi.Input<GetOrganizationFilterMember?>? member,
  final pulumi.Input<GetOrganizationFilterName?>? name,

  /// Field to order results by. Currently supported values: `name`.
  /// When not specified, results are ordered by hierarchy.
  /// Available values: "name".
  final pulumi.Input<String?>? orderBy,

  /// The amount of items to return. Defaults to 10.
  final pulumi.Input<int?>? pageSize,

  /// An opaque token returned from the last list response that when
  /// provided will retrieve the next page.
  final pulumi.Input<String?>? pageToken,
  final pulumi.Input<GetOrganizationFilterParent?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containing':
          ?pulumi.Input.mapOptionalInputValue<
            GetOrganizationFilterContaining,
            Map<String, dynamic>
          >(containing, (value) => value.toMap()),
      'direction': ?direction,
      'ids': ?ids,
      'member':
          ?pulumi.Input.mapOptionalInputValue<
            GetOrganizationFilterMember,
            Map<String, dynamic>
          >(member, (value) => value.toMap()),
      'name':
          ?pulumi.Input.mapOptionalInputValue<
            GetOrganizationFilterName,
            Map<String, dynamic>
          >(name, (value) => value.toMap()),
      'orderBy': ?orderBy,
      'pageSize': ?pageSize,
      'pageToken': ?pageToken,
      'parent':
          ?pulumi.Input.mapOptionalInputValue<
            GetOrganizationFilterParent,
            Map<String, dynamic>
          >(parent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containing: pulumi.decodeOptionalObjectInput(
        map['containing'],
        GetOrganizationFilterContaining.fromMap,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      ids: pulumi.decodeOptionalInput(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      member: pulumi.decodeOptionalObjectInput(
        map['member'],
        GetOrganizationFilterMember.fromMap,
      ),
      name: pulumi.decodeOptionalObjectInput(
        map['name'],
        GetOrganizationFilterName.fromMap,
      ),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
      pageSize: pulumi.decodeOptionalInput(map['pageSize'], pulumi.decodeInt),
      pageToken: pulumi.decodeOptionalInput(
        map['pageToken'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalObjectInput(
        map['parent'],
        GetOrganizationFilterParent.fromMap,
      ),
    );
  }
}
