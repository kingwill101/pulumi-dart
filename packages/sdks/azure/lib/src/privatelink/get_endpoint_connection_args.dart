// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_privatelink_get_endpoint_connection_get_endpoint_connection_args_doc}
/// Arguments for getEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_privatelink_get_endpoint_connection_get_endpoint_connection_args_doc}
class const GetEndpointConnectionArgs({
  /// Specifies the Name of the private endpoint.
  required final pulumi.Input<String> name,

  /// Specifies the Name of the Resource Group within which the private endpoint exists.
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
