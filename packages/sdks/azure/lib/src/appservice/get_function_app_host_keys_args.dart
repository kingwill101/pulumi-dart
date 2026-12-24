// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_get_function_app_host_keys_get_function_app_host_keys_args_doc}
/// Arguments for getFunctionAppHostKeys.
/// {@endtemplate}
/// {@macro pulumi_appservice_get_function_app_host_keys_get_function_app_host_keys_args_doc}
class const GetFunctionAppHostKeysArgs({
  /// The name of the Function App.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Function App exists.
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
