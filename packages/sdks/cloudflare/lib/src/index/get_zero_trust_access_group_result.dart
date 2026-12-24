// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_group_exclude.dart';
import 'get_zero_trust_access_group_filter.dart';
import 'get_zero_trust_access_group_include.dart';
import 'get_zero_trust_access_group_is_default.dart';
import 'get_zero_trust_access_group_require.dart';

/// Result data returned by getZeroTrustAccessGroup.
class const GetZeroTrustAccessGroupResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// Rules evaluated with a NOT logical operator. To match a policy, a user cannot meet any of the Exclude rules.
  final List<GetZeroTrustAccessGroupExclude>? excludes,
  final GetZeroTrustAccessGroupFilter? filter,

  /// UUID.
  final String? groupId,

  /// UUID.
  final String? id,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  final List<GetZeroTrustAccessGroupInclude>? includes,

  /// Rules evaluated with an AND logical operator. To match a policy, a user must meet all of the Require rules.
  final List<GetZeroTrustAccessGroupIsDefault>? isDefaults,

  /// The name of the Access group.
  final String? name,

  /// Rules evaluated with an AND logical operator. To match a policy, a user must meet all of the Require rules.
  final List<GetZeroTrustAccessGroupRequire>? requires,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'excludes': ?switch (excludes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessGroupExclude,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filter': ?filter?.toMap(),
      'groupId': ?groupId,
      'id': ?id,
      'includes': ?switch (includes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessGroupInclude,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'isDefaults': ?switch (isDefaults) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessGroupIsDefault,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'requires': ?switch (requires) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessGroupRequire,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      excludes: pulumi.decodeOptional(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessGroupExclude.fromMap,
        ),
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustAccessGroupFilter.fromMap,
      ),
      groupId: pulumi.decodeOptional(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includes: pulumi.decodeOptional(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessGroupInclude.fromMap,
        ),
      ),
      isDefaults: pulumi.decodeOptional(
        map['isDefaults'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessGroupIsDefault.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requires: pulumi.decodeOptional(
        map['requires'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessGroupRequire.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
