// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_scope_connection_args_doc}
/// The set of arguments for ScopeConnection.
/// {@endtemplate}
/// {@macro pulumi_network_scope_connection_args_doc}
class const ScopeConnectionArgs({
  /// A description of the scope connection.
  final pulumi.Input<String?>? description,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource ID.
  final pulumi.Input<String?>? resourceId,

  /// Name for the cross-tenant connection.
  final pulumi.Input<String?>? scopeConnectionName,

  /// Tenant ID.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
      'resourceId': ?resourceId,
      'scopeConnectionName': ?scopeConnectionName,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      scopeConnectionName: pulumi.decodeOptionalInput(
        map['scopeConnectionName'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
