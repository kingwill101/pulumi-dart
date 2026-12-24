// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_managed_environment_auth_token_args_doc}
/// Arguments for getManagedEnvironmentAuthToken.
/// {@endtemplate}
/// {@macro pulumi_app_get_managed_environment_auth_token_args_doc}
class const GetManagedEnvironmentAuthTokenArgs({
  /// Name of the Managed Environment.
  required final pulumi.Input<String> environmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentName': environmentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
