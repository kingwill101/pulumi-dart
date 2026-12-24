// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_groups_result_exclude.dart';
import 'get_zero_trust_access_groups_result_include.dart';
import 'get_zero_trust_access_groups_result_is_default.dart';
import 'get_zero_trust_access_groups_result_require.dart';

class const GetZeroTrustAccessGroupsResult({
  /// Rules evaluated with a NOT logical operator. To match a policy, a user cannot meet any of the Exclude rules.
  required final pulumi.Input<List<GetZeroTrustAccessGroupsResultExclude>>
  excludes,

  /// UUID.
  required final pulumi.Input<String> id,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  required final pulumi.Input<List<GetZeroTrustAccessGroupsResultInclude>>
  includes,

  /// Rules evaluated with an AND logical operator. To match a policy, a user must meet all of the Require rules.
  required final pulumi.Input<List<GetZeroTrustAccessGroupsResultIsDefault>>
  isDefaults,

  /// The name of the Access group.
  required final pulumi.Input<String> name,

  /// Rules evaluated with an AND logical operator. To match a policy, a user must meet all of the Require rules.
  required final pulumi.Input<List<GetZeroTrustAccessGroupsResultRequire>>
  requires,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessGroupsResultExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessGroupsResultExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'includes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessGroupsResultInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessGroupsResultInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isDefaults':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessGroupsResultIsDefault>,
            List<Map<String, dynamic>>
          >(
            isDefaults,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessGroupsResultIsDefault,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'requires':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessGroupsResultRequire>,
            List<Map<String, dynamic>>
          >(
            requires,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessGroupsResultRequire,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludes: pulumi.decodeInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessGroupsResultExclude.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessGroupsResultInclude.fromMap,
        ),
      ),
      isDefaults: pulumi.decodeInput(
        map['isDefaults'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessGroupsResultIsDefault.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requires: pulumi.decodeInput(
        map['requires'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessGroupsResultRequire.fromMap,
        ),
      ),
    );
  }
}
