// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_get_integration_account_partner_args_doc}
/// Arguments for getIntegrationAccountPartner.
/// {@endtemplate}
/// {@macro pulumi_logic_get_integration_account_partner_args_doc}
class const GetIntegrationAccountPartnerArgs({
  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The integration account partner name.
  required final pulumi.Input<String> partnerName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': integrationAccountName,
      'partnerName': partnerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      partnerName: pulumi.decodeInput(map['partnerName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
