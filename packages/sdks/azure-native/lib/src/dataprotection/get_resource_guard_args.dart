// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataprotection_get_resource_guard_args_doc}
/// Arguments for getResourceGuard.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_get_resource_guard_args_doc}
class const GetResourceGuardArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of ResourceGuard
  required final pulumi.Input<String> resourceGuardsName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceGuardsName': resourceGuardsName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceGuardsName: pulumi.decodeInput(
        map['resourceGuardsName'],
        pulumi.decodeString,
      ),
    );
  }
}
