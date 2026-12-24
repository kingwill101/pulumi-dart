// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_scope_connection_args_doc}
/// Arguments for getScopeConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_scope_connection_args_doc}
class const GetScopeConnectionArgs({
  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Name for the cross-tenant connection.
  required final pulumi.Input<String> scopeConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
      'scopeConnectionName': scopeConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeConnectionName: pulumi.decodeInput(
        map['scopeConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
