// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_beyondcorp_v1_get_organization_partner_tenant_proxy_config_iam_policy_args_doc}
/// Arguments for getOrganizationPartnerTenantProxyConfigIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1_get_organization_partner_tenant_proxy_config_iam_policy_args_doc}
class const GetOrganizationPartnerTenantProxyConfigIamPolicyArgs({
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> partnerTenantId,
  required final pulumi.Input<String> proxyConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'organizationId': organizationId,
      'partnerTenantId': partnerTenantId,
      'proxyConfigId': proxyConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      partnerTenantId: pulumi.decodeInput(
        map['partnerTenantId'],
        pulumi.decodeString,
      ),
      proxyConfigId: pulumi.decodeInput(
        map['proxyConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
