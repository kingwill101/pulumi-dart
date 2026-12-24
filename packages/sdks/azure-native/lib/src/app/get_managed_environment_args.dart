// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_managed_environment_args_doc}
/// Arguments for getManagedEnvironment.
/// {@endtemplate}
/// {@macro pulumi_app_get_managed_environment_args_doc}
class const GetManagedEnvironmentArgs({
  /// Name of the Environment.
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
