// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_list_container_app_secrets_args_doc}
/// Arguments for listContainerAppSecrets.
/// {@endtemplate}
/// {@macro pulumi_app_list_container_app_secrets_args_doc}
class const ListContainerAppSecretsArgs({
  /// Name of the Container App.
  required final pulumi.Input<String> containerAppName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppName': containerAppName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppName: pulumi.decodeInput(
        map['containerAppName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
