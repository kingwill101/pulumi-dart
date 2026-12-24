// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_credential_operation_args_doc}
/// Arguments for getCredentialOperation.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_credential_operation_args_doc}
class const GetCredentialOperationArgs({
  /// Credential name
  required final pulumi.Input<String> credentialName,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialName': credentialName,
      'factoryName': factoryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialName: pulumi.decodeInput(
        map['credentialName'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
