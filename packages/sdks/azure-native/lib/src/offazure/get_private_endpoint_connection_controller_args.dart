// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_get_private_endpoint_connection_controller_args_doc}
/// Arguments for getPrivateEndpointConnectionController.
/// {@endtemplate}
/// {@macro pulumi_offazure_get_private_endpoint_connection_controller_args_doc}
class const GetPrivateEndpointConnectionControllerArgs({
  /// Private link resource name.
  required final pulumi.Input<String> peConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site name
  required final pulumi.Input<String> siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peConnectionName': peConnectionName,
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peConnectionName: pulumi.decodeInput(
        map['peConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
    );
  }
}
