// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_group_exclude.dart';
import 'access_group_include.dart';
import 'access_group_require.dart';

/// {@template pulumi_index_access_group_access_group_args_doc}
/// The set of arguments for AccessGroup.
/// {@endtemplate}
/// {@macro pulumi_index_access_group_access_group_args_doc}
class const AccessGroupArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Rules evaluated with a NOT logical operator. To match a policy, a user cannot meet any of the Exclude rules.
  final pulumi.Input<List<AccessGroupExclude>?>? excludes,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  required final pulumi.Input<List<AccessGroupInclude>> includes,

  /// Whether this is the default group
  final pulumi.Input<bool?>? isDefault,

  /// The name of the Access group.
  required final pulumi.Input<String> name,

  /// Rules evaluated with an AND logical operator. To match a policy, a user must meet all of the Require rules.
  final pulumi.Input<List<AccessGroupRequire>?>? requires,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessGroupExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  AccessGroupExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includes':
          pulumi.Input.mapInputValue<
            List<AccessGroupInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  AccessGroupInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isDefault': ?isDefault,
      'name': name,
      'requires':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessGroupRequire>,
            List<Map<String, dynamic>>
          >(
            requires,
            (value) =>
                pulumi.Input.encodeList<
                  AccessGroupRequire,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(value, AccessGroupExclude.fromMap),
      ),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(value, AccessGroupInclude.fromMap),
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requires: pulumi.decodeOptionalInput(
        map['requires'],
        (value) => pulumi.decodeObjectList(value, AccessGroupRequire.fromMap),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
