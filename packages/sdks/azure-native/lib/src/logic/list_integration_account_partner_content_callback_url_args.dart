// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_list_integration_account_partner_content_callback_url_args_doc}
/// Arguments for listIntegrationAccountPartnerContentCallbackUrl.
/// {@endtemplate}
/// {@macro pulumi_logic_list_integration_account_partner_content_callback_url_args_doc}
class const ListIntegrationAccountPartnerContentCallbackUrlArgs({
  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The key type.
  final pulumi.Input<dynamic>? keyType,

  /// The expiry time.
  final pulumi.Input<String?>? notAfter,

  /// The integration account partner name.
  required final pulumi.Input<String> partnerName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': integrationAccountName,
      'keyType': ?keyType,
      'notAfter': ?notAfter,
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
      keyType: pulumi.decodeOptionalInput(map['keyType'], (value) => value),
      notAfter: pulumi.decodeOptionalInput(
        map['notAfter'],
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
