// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_private_endpoint_connection_args_doc}
/// The set of arguments for PrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_offazure_private_endpoint_connection_args_doc}
class const PrivateEndpointConnectionArgs({
  /// Private link resource name.
  final pulumi.Input<String?>? peConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Site name.
  required final pulumi.Input<String> siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'peConnectionName': ?peConnectionName,
      'resourceGroupName': resourceGroupName,
      'siteName': siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      peConnectionName: pulumi.decodeOptionalInput(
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
