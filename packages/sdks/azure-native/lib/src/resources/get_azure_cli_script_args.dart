// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_get_azure_cli_script_args_doc}
/// Arguments for getAzureCliScript.
/// {@endtemplate}
/// {@macro pulumi_resources_get_azure_cli_script_args_doc}
class const GetAzureCliScriptArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment script.
  required final pulumi.Input<String> scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'scriptName': scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
    );
  }
}
