// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_discovery_get_tool_args_doc}
/// Arguments for getTool.
/// {@endtemplate}
/// {@macro pulumi_discovery_get_tool_args_doc}
class const GetToolArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Tool
  required final pulumi.Input<String> toolName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'toolName': toolName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      toolName: pulumi.decodeInput(map['toolName'], pulumi.decodeString),
    );
  }
}
