// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_get_virtual_endpoint_args_doc}
/// Arguments for getVirtualEndpoint.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_get_virtual_endpoint_args_doc}
class const GetVirtualEndpointArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// Base name of the virtual endpoints.
  required final pulumi.Input<String> virtualEndpointName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'virtualEndpointName': virtualEndpointName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      virtualEndpointName: pulumi.decodeInput(
        map['virtualEndpointName'],
        pulumi.decodeString,
      ),
    );
  }
}
