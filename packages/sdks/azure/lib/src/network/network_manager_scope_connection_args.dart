// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_scope_connection_network_manager_scope_connection_args_doc}
/// The set of arguments for NetworkManagerScopeConnection.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_scope_connection_network_manager_scope_connection_args_doc}
class const NetworkManagerScopeConnectionArgs({
  /// A description of the Network Manager Scope Connection.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Network Manager Scope Connection. Changing this forces a new Network Manager Scope Connection to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Network Manager Scope Connection. Changing this forces a new Network Manager Scope Connection to be created.
  required final pulumi.Input<String> networkManagerId,

  /// Specifies the Resource ID of the target scope which the Network Manager is connected to. It should be either Subscription ID or Management Group ID.
  required final pulumi.Input<String> targetScopeId,

  /// Specifies the Tenant ID of the Resource which the Network Manager is connected to.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'networkManagerId': networkManagerId,
      'targetScopeId': targetScopeId,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
      targetScopeId: pulumi.decodeInput(
        map['targetScopeId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
