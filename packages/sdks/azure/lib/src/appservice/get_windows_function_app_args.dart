// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_get_windows_function_app_get_windows_function_app_args_doc}
/// Arguments for getWindowsFunctionApp.
/// {@endtemplate}
/// {@macro pulumi_appservice_get_windows_function_app_get_windows_function_app_args_doc}
class const GetWindowsFunctionAppArgs({
  /// The name of this Windows Function App.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Windows Function App exists.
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
