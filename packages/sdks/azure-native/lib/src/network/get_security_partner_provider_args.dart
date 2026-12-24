// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_security_partner_provider_args_doc}
/// Arguments for getSecurityPartnerProvider.
/// {@endtemplate}
/// {@macro pulumi_network_get_security_partner_provider_args_doc}
class const GetSecurityPartnerProviderArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Security Partner Provider.
  required final pulumi.Input<String> securityPartnerProviderName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'securityPartnerProviderName': securityPartnerProviderName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityPartnerProviderName: pulumi.decodeInput(
        map['securityPartnerProviderName'],
        pulumi.decodeString,
      ),
    );
  }
}
