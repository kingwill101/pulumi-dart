// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logicapps_integration_account_schema_integration_account_schema_args_doc}
/// The set of arguments for IntegrationAccountSchema.
/// {@endtemplate}
/// {@macro pulumi_logicapps_integration_account_schema_integration_account_schema_args_doc}
class const IntegrationAccountSchemaArgs({
  /// The content of the Logic App Integration Account Schema.
  required final pulumi.Input<String> content,

  /// The file name of the Logic App Integration Account Schema.
  final pulumi.Input<String?>? fileName,

  /// The name of the Logic App Integration Account. Changing this forces a new Logic App Integration Account Schema to be created.
  required final pulumi.Input<String> integrationAccountName,

  /// The metadata of the Logic App Integration Account Schema.
  final pulumi.Input<String?>? metadata,

  /// The name which should be used for this Logic App Integration Account Schema. Changing this forces a new Logic App Integration Account Schema to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Logic App Integration Account Schema should exist. Changing this forces a new Logic App Integration Account Schema to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'fileName': ?fileName,
      'integrationAccountName': integrationAccountName,
      'metadata': ?metadata,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
