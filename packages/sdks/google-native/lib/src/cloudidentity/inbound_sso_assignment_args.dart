// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_sso_assignment_sso_mode.dart';
import 'saml_sso_info.dart';
import 'sign_in_behavior.dart';

/// {@template pulumi_cloudidentity_v1_inbound_sso_assignment_args_doc}
/// The set of arguments for InboundSsoAssignment.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1_inbound_sso_assignment_args_doc}
class const InboundSsoAssignmentArgs({
  /// Immutable. The customer. For example: `customers/C0123abc`.
  final pulumi.Input<String?>? customer,

  /// Must be zero (which is the default value so it can be omitted) for assignments with `target_org_unit` set and must be greater-than-or-equal-to one for assignments with `target_group` set.
  final pulumi.Input<int?>? rank,

  /// SAML SSO details. Must be set if and only if `sso_mode` is set to `SAML_SSO`.
  final pulumi.Input<SamlSsoInfo?>? samlSsoInfo,

  /// Assertions about users assigned to an IdP will always be accepted from that IdP. This controls whether/when Google should redirect a user to the IdP. Unset (defaults) is the recommended configuration.
  final pulumi.Input<SignInBehavior?>? signInBehavior,

  /// Inbound SSO behavior.
  final pulumi.Input<InboundSsoAssignmentSsoMode?>? ssoMode,

  /// Immutable. Must be of the form `groups/{group}`.
  final pulumi.Input<String?>? targetGroup,

  /// Immutable. Must be of the form `orgUnits/{org_unit}`.
  final pulumi.Input<String?>? targetOrgUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customer': ?customer,
      'rank': ?rank,
      'samlSsoInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SamlSsoInfo,
            Map<String, dynamic>
          >(samlSsoInfo, (value) => value.toMap()),
      'signInBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            SignInBehavior,
            Map<String, dynamic>
          >(signInBehavior, (value) => value.toMap()),
      'ssoMode':
          ?pulumi.Input.mapOptionalInputValue<
            InboundSsoAssignmentSsoMode,
            String
          >(ssoMode, (value) => value.wireValue),
      'targetGroup': ?targetGroup,
      'targetOrgUnit': ?targetOrgUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customer: pulumi.decodeOptionalInput(
        map['customer'],
        pulumi.decodeString,
      ),
      rank: pulumi.decodeOptionalInput(map['rank'], pulumi.decodeInt),
      samlSsoInfo: pulumi.decodeOptionalObjectInput(
        map['samlSsoInfo'],
        SamlSsoInfo.fromMap,
      ),
      signInBehavior: pulumi.decodeOptionalObjectInput(
        map['signInBehavior'],
        SignInBehavior.fromMap,
      ),
      ssoMode: pulumi.decodeEnumOptionalInput(
        map['ssoMode'],
        InboundSsoAssignmentSsoMode.fromValue,
      ),
      targetGroup: pulumi.decodeOptionalInput(
        map['targetGroup'],
        pulumi.decodeString,
      ),
      targetOrgUnit: pulumi.decodeOptionalInput(
        map['targetOrgUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
