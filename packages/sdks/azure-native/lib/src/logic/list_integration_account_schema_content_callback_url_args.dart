// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logic_list_integration_account_schema_content_callback_url_args_doc}
/// Arguments for listIntegrationAccountSchemaContentCallbackUrl.
/// {@endtemplate}
/// {@macro pulumi_logic_list_integration_account_schema_content_callback_url_args_doc}
class const ListIntegrationAccountSchemaContentCallbackUrlArgs({
  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The key type.
  final pulumi.Input<dynamic>? keyType,

  /// The expiry time.
  final pulumi.Input<String?>? notAfter,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The integration account schema name.
  required final pulumi.Input<String> schemaName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': integrationAccountName,
      'keyType': ?keyType,
      'notAfter': ?notAfter,
      'resourceGroupName': resourceGroupName,
      'schemaName': schemaName,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaName: pulumi.decodeInput(map['schemaName'], pulumi.decodeString),
    );
  }
}
