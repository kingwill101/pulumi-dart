// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_get_integration_account_certificate_args_doc}
/// Arguments for getIntegrationAccountCertificate.
/// {@endtemplate}
/// {@macro pulumi_logic_get_integration_account_certificate_args_doc}
class const GetIntegrationAccountCertificateArgs({
  /// The integration account certificate name.
  required final pulumi.Input<String> certificateName,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': certificateName,
      'integrationAccountName': integrationAccountName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
