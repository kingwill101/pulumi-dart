// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_app_get_connected_environment_args_doc}
/// Arguments for getConnectedEnvironment.
/// {@endtemplate}
/// {@macro pulumi_app_get_connected_environment_args_doc}
class const GetConnectedEnvironmentArgs({
  /// Name of the connectedEnvironment.
  required final pulumi.Input<String> connectedEnvironmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedEnvironmentName': connectedEnvironmentName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
