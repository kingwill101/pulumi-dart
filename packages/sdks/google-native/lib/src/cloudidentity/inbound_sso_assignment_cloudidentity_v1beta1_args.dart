// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_sso_assignment_sso_mode_cloudidentity_v1beta1.dart';
import 'saml_sso_info_cloudidentity_v1beta1.dart';
import 'sign_in_behavior_cloudidentity_v1beta1.dart';

/// {@template pulumi_cloudidentity_v1beta1_inbound_sso_assignment_cloudidentity_v1beta1_args_doc}
/// The set of arguments for InboundSsoAssignment.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1beta1_inbound_sso_assignment_cloudidentity_v1beta1_args_doc}
class const InboundSsoAssignmentCloudidentityV1beta1Args({
  /// Immutable. The customer. For example: `customers/C0123abc`.
  final pulumi.Input<String?>? customer,

  /// Must be zero (which is the default value so it can be omitted) for assignments with `target_org_unit` set and must be greater-than-or-equal-to one for assignments with `target_group` set.
  final pulumi.Input<int?>? rank,

  /// SAML SSO details. Must be set if and only if `sso_mode` is set to `SAML_SSO`.
  final pulumi.Input<SamlSsoInfoCloudidentityV1beta1?>? samlSsoInfo,

  /// Assertions about users assigned to an IdP will always be accepted from that IdP. This controls whether/when Google should redirect a user to the IdP. Unset (defaults) is the recommended configuration.
  final pulumi.Input<SignInBehaviorCloudidentityV1beta1?>? signInBehavior,

  /// Inbound SSO behavior.
  final pulumi.Input<InboundSsoAssignmentSsoModeCloudidentityV1beta1?>? ssoMode,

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
            SamlSsoInfoCloudidentityV1beta1,
            Map<String, dynamic>
          >(samlSsoInfo, (value) => value.toMap()),
      'signInBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            SignInBehaviorCloudidentityV1beta1,
            Map<String, dynamic>
          >(signInBehavior, (value) => value.toMap()),
      'ssoMode':
          ?pulumi.Input.mapOptionalInputValue<
            InboundSsoAssignmentSsoModeCloudidentityV1beta1,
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
        SamlSsoInfoCloudidentityV1beta1.fromMap,
      ),
      signInBehavior: pulumi.decodeOptionalObjectInput(
        map['signInBehavior'],
        SignInBehaviorCloudidentityV1beta1.fromMap,
      ),
      ssoMode: pulumi.decodeEnumOptionalInput(
        map['ssoMode'],
        InboundSsoAssignmentSsoModeCloudidentityV1beta1.fromValue,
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
