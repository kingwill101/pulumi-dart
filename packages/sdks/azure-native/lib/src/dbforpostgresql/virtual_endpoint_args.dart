// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_virtual_endpoint_args_doc}
/// The set of arguments for VirtualEndpoint.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_virtual_endpoint_args_doc}
class const VirtualEndpointArgs({
  /// Type of endpoint for the virtual endpoints.
  final pulumi.Input<dynamic>? endpointType,

  /// List of servers that one of the virtual endpoints can refer to.
  final pulumi.Input<List<String>?>? members,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// Base name of the virtual endpoints.
  final pulumi.Input<String?>? virtualEndpointName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointType': ?endpointType,
      'members': ?members,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'virtualEndpointName': ?virtualEndpointName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        (value) => value,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      virtualEndpointName: pulumi.decodeOptionalInput(
        map['virtualEndpointName'],
        pulumi.decodeString,
      ),
    );
  }
}
