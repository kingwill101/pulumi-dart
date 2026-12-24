// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_beyondcorp_v1alpha_get_proxy_config_args_doc}
/// Arguments for getProxyConfig.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1alpha_get_proxy_config_args_doc}
class const GetProxyConfigArgs({
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> partnerTenantId,
  required final pulumi.Input<String> proxyConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': organizationId,
      'partnerTenantId': partnerTenantId,
      'proxyConfigId': proxyConfigId,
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
      proxyConfigId: pulumi.decodeInput(
        map['proxyConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
