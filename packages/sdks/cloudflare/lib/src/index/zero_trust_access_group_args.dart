// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_group_exclude.dart';
import 'zero_trust_access_group_include.dart';
import 'zero_trust_access_group_require.dart';

/// {@template pulumi_index_zero_trust_access_group_zero_trust_access_group_args_doc}
/// The set of arguments for ZeroTrustAccessGroup.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_access_group_zero_trust_access_group_args_doc}
class const ZeroTrustAccessGroupArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Rules evaluated with a NOT logical operator. To match a policy, a user cannot meet any of the Exclude rules.
  final pulumi.Input<List<ZeroTrustAccessGroupExclude>?>? excludes,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  required final pulumi.Input<List<ZeroTrustAccessGroupInclude>> includes,

  /// Whether this is the default group
  final pulumi.Input<bool?>? isDefault,

  /// The name of the Access group.
  required final pulumi.Input<String> name,

  /// Rules evaluated with an AND logical operator. To match a policy, a user must meet all of the Require rules.
  final pulumi.Input<List<ZeroTrustAccessGroupRequire>?>? requires,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessGroupExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessGroupExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includes':
          pulumi.Input.mapInputValue<
            List<ZeroTrustAccessGroupInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessGroupInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isDefault': ?isDefault,
      'name': name,
      'requires':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessGroupRequire>,
            List<Map<String, dynamic>>
          >(
            requires,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessGroupRequire,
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
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustAccessGroupExclude.fromMap),
      ),
      includes: pulumi.decodeInput(
        map['includes'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustAccessGroupInclude.fromMap),
      ),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requires: pulumi.decodeOptionalInput(
        map['requires'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustAccessGroupRequire.fromMap),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
