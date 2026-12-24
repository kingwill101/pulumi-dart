// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_kaj_policy_config_default_key_access_justification_policy.dart';

/// {@template pulumi_kms_organization_kaj_policy_config_organization_kaj_policy_config_args_doc}
/// The set of arguments for OrganizationKajPolicyConfig.
/// {@endtemplate}
/// {@macro pulumi_kms_organization_kaj_policy_config_organization_kaj_policy_config_args_doc}
class const OrganizationKajPolicyConfigArgs({
  /// The default key access justification policy used when a CryptoKey is
  /// created in this organization. This is only used when a Key Access Justifications
  /// policy is not provided in the CreateCryptoKeyRequest.
  /// Structure is documented below.
  final pulumi.Input<
    OrganizationKajPolicyConfigDefaultKeyAccessJustificationPolicy?
  >?
  defaultKeyAccessJustificationPolicy,

  /// The organization number for which to retrieve config.
  required final pulumi.Input<String> organization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultKeyAccessJustificationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationKajPolicyConfigDefaultKeyAccessJustificationPolicy,
            Map<String, dynamic>
          >(defaultKeyAccessJustificationPolicy, (value) => value.toMap()),
      'organization': organization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultKeyAccessJustificationPolicy: pulumi.decodeOptionalObjectInput(
        map['defaultKeyAccessJustificationPolicy'],
        OrganizationKajPolicyConfigDefaultKeyAccessJustificationPolicy.fromMap,
      ),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
    );
  }
}
