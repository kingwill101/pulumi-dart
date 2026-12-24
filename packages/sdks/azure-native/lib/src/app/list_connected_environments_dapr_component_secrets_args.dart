// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_list_connected_environments_dapr_component_secrets_args_doc}
/// Arguments for listConnectedEnvironmentsDaprComponentSecrets.
/// {@endtemplate}
/// {@macro pulumi_app_list_connected_environments_dapr_component_secrets_args_doc}
class const ListConnectedEnvironmentsDaprComponentSecretsArgs({
  /// Name of the Dapr Component.
  required final pulumi.Input<String> componentName,

  /// Name of the connected environment.
  required final pulumi.Input<String> connectedEnvironmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': componentName,
      'connectedEnvironmentName': connectedEnvironmentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeInput(
        map['componentName'],
        pulumi.decodeString,
      ),
      connectedEnvironmentName: pulumi.decodeInput(
        map['connectedEnvironmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
