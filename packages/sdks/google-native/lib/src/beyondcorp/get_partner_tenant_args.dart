// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_beyondcorp_v1alpha_get_partner_tenant_args_doc}
/// Arguments for getPartnerTenant.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1alpha_get_partner_tenant_args_doc}
class const GetPartnerTenantArgs({
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> partnerTenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': organizationId,
      'partnerTenantId': partnerTenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      partnerTenantId: pulumi.decodeInput(
        map['partnerTenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
