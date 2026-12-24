// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_get_linux_function_app_get_linux_function_app_args_doc}
/// Arguments for getLinuxFunctionApp.
/// {@endtemplate}
/// {@macro pulumi_appservice_get_linux_function_app_get_linux_function_app_args_doc}
class const GetLinuxFunctionAppArgs({
  /// The name which should be used for this Linux Function App.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Linux Function App should exist.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
