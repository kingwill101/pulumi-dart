// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_postgresql_flexible_server_virtual_endpoint_flexible_server_virtual_endpoint_args_doc}
/// The set of arguments for FlexibleServerVirtualEndpoint.
/// {@endtemplate}
/// {@macro pulumi_postgresql_flexible_server_virtual_endpoint_flexible_server_virtual_endpoint_args_doc}
class const FlexibleServerVirtualEndpointArgs({
  /// The name of the Virtual Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Resource ID of the *Replica* Postgres Flexible Server this should be associated with
  ///
  /// &gt; **Note:** If a fail-over has occurred, you will be unable to update `replicaServerId`. You can remove the resource from state and reimport it back in with `sourceServerId` and `replicaServerId` flipped and then update `replicaServerId`.
  required final pulumi.Input<String> replicaServerId,

  /// The Resource ID of the *Source* Postgres Flexible Server this should be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> sourceServerId,

  /// The type of Virtual Endpoint. Currently only `ReadWrite` is supported. Changing this forces a new resource to be created.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'replicaServerId': replicaServerId,
      'sourceServerId': sourceServerId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      replicaServerId: pulumi.decodeInput(
        map['replicaServerId'],
        pulumi.decodeString,
      ),
      sourceServerId: pulumi.decodeInput(
        map['sourceServerId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
