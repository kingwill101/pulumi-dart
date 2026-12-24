// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_list_integration_account_agreement_content_callback_url_args_doc}
/// Arguments for listIntegrationAccountAgreementContentCallbackUrl.
/// {@endtemplate}
/// {@macro pulumi_logic_list_integration_account_agreement_content_callback_url_args_doc}
class const ListIntegrationAccountAgreementContentCallbackUrlArgs({
  /// The integration account agreement name.
  required final pulumi.Input<String> agreementName,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The key type.
  final pulumi.Input<dynamic>? keyType,

  /// The expiry time.
  final pulumi.Input<String?>? notAfter,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreementName': agreementName,
      'integrationAccountName': integrationAccountName,
      'keyType': ?keyType,
      'notAfter': ?notAfter,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreementName: pulumi.decodeInput(
        map['agreementName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      keyType: pulumi.decodeOptionalInput(map['keyType'], (value) => value),
      notAfter: pulumi.decodeOptionalInput(
        map['notAfter'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
