// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_get_function_app_get_function_app_args_doc}
/// Arguments for getFunctionApp.
/// {@endtemplate}
/// {@macro pulumi_appservice_get_function_app_get_function_app_args_doc}
class const GetFunctionAppArgs({
  /// The name of the Function App resource.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Function App exists.
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
