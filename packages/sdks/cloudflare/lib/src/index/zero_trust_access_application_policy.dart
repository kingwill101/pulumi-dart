// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_policy_connection_rules.dart';
import 'zero_trust_access_application_policy_exclude.dart';
import 'zero_trust_access_application_policy_include.dart';
import 'zero_trust_access_application_policy_mfa_config.dart';
import 'zero_trust_access_application_policy_require.dart';

class const ZeroTrustAccessApplicationPolicy({
  /// The rules that define how users may connect to the targets secured by your application.
  final pulumi.Input<ZeroTrustAccessApplicationPolicyConnectionRules?>?
  connectionRules,

  /// The action Access will take if a user matches this policy. Infrastructure application policies can only use the Allow action.
  /// Available values: "allow", "deny", "nonIdentity", "bypass".
  final pulumi.Input<String?>? decision,

  /// Rules evaluated with a NOT logical operator. To match the policy, a user cannot meet any of the Exclude rules.
  final pulumi.Input<List<ZeroTrustAccessApplicationPolicyExclude>?>? excludes,

  /// The UUID of the policy
  final pulumi.Input<String?>? id,

  /// Rules evaluated with an OR logical operator. A user needs to meet only one of the Include rules.
  final pulumi.Input<List<ZeroTrustAccessApplicationPolicyInclude>?>? includes,

  /// Configures multi-factor authentication (MFA) settings for this policy. For infrastructure applications, supported authenticators are `pivKey` and `sshFido2Key`; for other application types use `totp`, `biometrics`, or `securityKey`.
  final pulumi.Input<ZeroTrustAccessApplicationPolicyMfaConfig?>? mfaConfig,

  /// The name of the Access policy.
  final pulumi.Input<String?>? name,

  /// The order of execution for this policy. Must be unique for each policy within an app.
  final pulumi.Input<int?>? precedence,

  /// Rules evaluated with an AND logical operator. To match the policy, a user must meet all of the Require rules.
  final pulumi.Input<List<ZeroTrustAccessApplicationPolicyRequire>?>? requires,

  /// The amount of time that tokens issued for the application will be valid. Must be in the format `300ms` or `2h45m`. Valid time units are: ns, us (or µs), ms, s, m, h. Takes precedence over the application's `sessionDuration`. Only for policies created in the application (with `include`), and not supported by infrastructure applications.
  final pulumi.Input<String?>? sessionDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionRules':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyConnectionRules,
            Map<String, dynamic>
          >(connectionRules, (value) => value.toMap()),
      'decision': ?decision,
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationPolicyExclude>,
            List<Map<String, dynamic>>
          >(
            excludes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationPolicyExclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationPolicyInclude>,
            List<Map<String, dynamic>>
          >(
            includes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationPolicyInclude,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mfaConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationPolicyMfaConfig,
            Map<String, dynamic>
          >(mfaConfig, (value) => value.toMap()),
      'name': ?name,
      'precedence': ?precedence,
      'requires':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationPolicyRequire>,
            List<Map<String, dynamic>>
          >(
            requires,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationPolicyRequire,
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
        ZeroTrustAccessApplicationPolicyConnectionRules.fromMap,
      ),
      decision: pulumi.decodeOptionalInput(
        map['decision'],
        pulumi.decodeString,
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationPolicyExclude.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      includes: pulumi.decodeOptionalInput(
        map['includes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationPolicyInclude.fromMap,
        ),
      ),
      mfaConfig: pulumi.decodeOptionalObjectInput(
        map['mfaConfig'],
        ZeroTrustAccessApplicationPolicyMfaConfig.fromMap,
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
          ZeroTrustAccessApplicationPolicyRequire.fromMap,
        ),
      ),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
