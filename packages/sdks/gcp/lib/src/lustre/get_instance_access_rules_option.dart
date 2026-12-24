// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_access_rules_option_access_rule.dart';

class const GetInstanceAccessRulesOption({
  /// The access rules for the instance.
  required final pulumi.Input<List<GetInstanceAccessRulesOptionAccessRule>>
  accessRules,

  /// The user squash GID for the default access rule.
  /// This user squash GID applies to all root users connecting from clients
  /// that are not matched by any of the access rules. If not set, the default
  /// is 0 (no GID squash).
  required final pulumi.Input<int> defaultSquashGid,

  /// The squash mode for the default access rule.
  /// Possible values:
  /// NO_SQUASH
  /// ROOT_SQUASH
  required final pulumi.Input<String> defaultSquashMode,

  /// The user squash UID for the default access rule.
  /// This user squash UID applies to all root users connecting from clients
  /// that are not matched by any of the access rules. If not set, the default
  /// is 0 (no UID squash).
  required final pulumi.Input<int> defaultSquashUid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRules':
          pulumi.Input.mapInputValue<
            List<GetInstanceAccessRulesOptionAccessRule>,
            List<Map<String, dynamic>>
          >(
            accessRules,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceAccessRulesOptionAccessRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultSquashGid': defaultSquashGid,
      'defaultSquashMode': defaultSquashMode,
      'defaultSquashUid': defaultSquashUid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRules: pulumi.decodeInput(
        map['accessRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceAccessRulesOptionAccessRule.fromMap,
        ),
      ),
      defaultSquashGid: pulumi.decodeInput(
        map['defaultSquashGid'],
        pulumi.decodeInt,
      ),
      defaultSquashMode: pulumi.decodeInput(
        map['defaultSquashMode'],
        pulumi.decodeString,
      ),
      defaultSquashUid: pulumi.decodeInput(
        map['defaultSquashUid'],
        pulumi.decodeInt,
      ),
    );
  }
}
