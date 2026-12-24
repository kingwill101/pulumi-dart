// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_application_policy_connection_rules.dart';
import 'access_application_policy_exclude.dart';
import 'access_application_policy_include.dart';
import 'access_application_policy_mfa_config.dart';
import 'access_application_policy_require.dart';

class const AccessApplicationPolicy({
  /// The rules that define how users may connect to the targets secured by your application.
  final pulumi.Input<AccessApplicationPolicyConnectionRules?>? connectionRules,

  /// The action Access will take if a user matches this policy. Infrastructure application policies can only use the Allow action.
  /// Available values: "allow", "deny", "nonIdentity", "bypass".
  final pulumi.Input<String?>? decision,

  /// Rules evaluated with a NOT logical operator. To match the policy, a user cannot meet any of the Exclude rules.
  final pulumi.Input<List<AccessApplicationPolicyExclude>?>? excludes,

  /// The UUID of the policy
  final pulumi.Input<String?>? id,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  final pulumi.Input<List<AccessApplicationPolicyInclude>?>? includes,

  /// Configures multi-factor authentication (MFA) settings for this policy. For infrastructure applications, supported authenticators are `pivKey` and `sshFido2Key`; for other application types use `totp`, `biometrics`, or `securityKey`.
  final pulumi.Input<AccessApplicationPolicyMfaConfig?>? mfaConfig,

  /// The name of the Access policy.
  final pulumi.Input<String?>? name,

  /// The order of execution for this policy. Must be unique for each policy within an app.
  final pulumi.Input<int?>? precedence,

  /// Rules evaluated with an AND logical operator. To match the policy, a user must meet all of the Require rules.
  final pulumi.Input<List<AccessApplicationPolicyRequire>?>? requires,

  /// The amount of time that tokens issued for the application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h. Takes precedence over the application's `sessionDuration`. Only for policies created in the application (with `include`), and not supported by infrastructure applications.
  final pulumi.Input<String?>? sessionDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionRules':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyConnectionRules,
            Map<String, dynamic>
          >(connectionRules, (value) => value.toMap()),
      'decision': ?decision,
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessApplicationPolicyExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  AccessApplicationPolicyExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessApplicationPolicyInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  AccessApplicationPolicyInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mfaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationPolicyMfaConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'name': ?name,
      'precedence': ?precedence,
      'requires':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessApplicationPolicyRequire>,
            List<Map<String, dynamic>>
          >(
            requires,
            (value) =>
                pulumi.Input.encodeList<
                  AccessApplicationPolicyRequire,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sessionDuration': ?sessionDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionRules: pulumi.decodeOptionalObjectInput(
        map['connectionRules'],
        AccessApplicationPolicyConnectionRules.fromMap,
      ),
      decision: pulumi.decodeOptionalInput(
        map['decision'],
        pulumi.decodeString,
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessApplicationPolicyExclude.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessApplicationPolicyInclude.fromMap,
        ),
      ),
      mfaConfig: pulumi.decodeOptionalObjectInput(
        map['mfaConfig'],
        AccessApplicationPolicyMfaConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeOptionalInput(
        map['precedence'],
        pulumi.decodeInt,
      ),
      requires: pulumi.decodeOptionalInput(
        map['requires'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessApplicationPolicyRequire.fromMap,
        ),
      ),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
