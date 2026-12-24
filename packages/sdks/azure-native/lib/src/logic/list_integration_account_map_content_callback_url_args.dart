// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_list_integration_account_map_content_callback_url_args_doc}
/// Arguments for listIntegrationAccountMapContentCallbackUrl.
/// {@endtemplate}
/// {@macro pulumi_logic_list_integration_account_map_content_callback_url_args_doc}
class const ListIntegrationAccountMapContentCallbackUrlArgs({
  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The key type.
  final pulumi.Input<dynamic>? keyType,

  /// The integration account map name.
  required final pulumi.Input<String> mapName,

  /// The expiry time.
  final pulumi.Input<String?>? notAfter,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': integrationAccountName,
      'keyType': ?keyType,
      'mapName': mapName,
      'notAfter': ?notAfter,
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
      mapName: pulumi.decodeInput(map['mapName'], pulumi.decodeString),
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
