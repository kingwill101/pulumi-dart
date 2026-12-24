// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_list_dapr_component_secrets_args_doc}
/// Arguments for listDaprComponentSecrets.
/// {@endtemplate}
/// {@macro pulumi_app_list_dapr_component_secrets_args_doc}
class const ListDaprComponentSecretsArgs({
  /// Name of the Dapr Component.
  required final pulumi.Input<String> componentName,

  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentName': componentName,
      'environmentName': environmentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentName: pulumi.decodeInput(
        map['componentName'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
