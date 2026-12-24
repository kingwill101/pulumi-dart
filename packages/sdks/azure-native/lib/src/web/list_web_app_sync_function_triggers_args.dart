// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_list_web_app_sync_function_triggers_args_doc}
/// Arguments for listWebAppSyncFunctionTriggers.
/// {@endtemplate}
/// {@macro pulumi_web_list_web_app_sync_function_triggers_args_doc}
class const ListWebAppSyncFunctionTriggersArgs({
  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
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
