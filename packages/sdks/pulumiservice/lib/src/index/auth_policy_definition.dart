// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_policy_decision.dart';
import 'auth_policy_permission_level.dart';
import 'auth_policy_token_type.dart';

class const AuthPolicyDefinition({
  /// The permission level for organization tokens.
  final pulumi.Input<List<AuthPolicyPermissionLevel>?>? authorizedPermissions,

  /// The rule type of this policy definition.
  required final pulumi.Input<AuthPolicyDecision> decision,

  /// The role ID for organization tokens.
  final pulumi.Input<String?>? roleID,

  /// OIDC rules to set for this policy.
  required final pulumi.Input<Map<String, String>> rules,

  /// The runner ID for deployment runner tokens.
  final pulumi.Input<String?>? runnerID,

  /// The team name for team tokens.
  final pulumi.Input<String?>? teamName,

  /// The token type for this policy definition.
  required final pulumi.Input<AuthPolicyTokenType> tokenType,

  /// The user login for personal tokens.
  final pulumi.Input<String?>? userLogin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthPolicyPermissionLevel>,
            List<String>
          >(
            authorizedPermissions,
            (value) =>
                pulumi.Input.encodeList<AuthPolicyPermissionLevel, String>(
                  value,
                  (value) => value.wireValue,
                ),
          ),
      'decision': pulumi.Input.mapInputValue<AuthPolicyDecision, String>(
        decision,
        (value) => value.wireValue,
      ),
      'roleID': ?roleID,
      'rules': rules,
      'runnerID': ?runnerID,
      'teamName': ?teamName,
      'tokenType': pulumi.Input.mapInputValue<AuthPolicyTokenType, String>(
        tokenType,
        (value) => value.wireValue,
      ),
      'userLogin': ?userLogin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedPermissions: pulumi.decodeOptionalInput(
        map['authorizedPermissions'],
        (value) =>
            pulumi.decodeEnumList(value, AuthPolicyPermissionLevel.fromValue),
      ),
      decision: pulumi.decodeEnumInput(
        map['decision'],
        AuthPolicyDecision.fromValue,
      ),
      roleID: pulumi.decodeOptionalInput(map['roleID'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      runnerID: pulumi.decodeOptionalInput(
        map['runnerID'],
        pulumi.decodeString,
      ),
      teamName: pulumi.decodeOptionalInput(
        map['teamName'],
        pulumi.decodeString,
      ),
      tokenType: pulumi.decodeEnumInput(
        map['tokenType'],
        AuthPolicyTokenType.fromValue,
      ),
      userLogin: pulumi.decodeOptionalInput(
        map['userLogin'],
        pulumi.decodeString,
      ),
    );
  }
}
