// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuredatatransfer_get_flow_stream_connection_string_args_doc}
/// Arguments for getFlowStreamConnectionString.
/// {@endtemplate}
/// {@macro pulumi_azuredatatransfer_get_flow_stream_connection_string_args_doc}
class const GetFlowStreamConnectionStringArgs({
  /// The name for the connection that is to be requested.
  required final pulumi.Input<String> connectionName,

  /// The name for the flow that is to be onboarded.
  required final pulumi.Input<String> flowName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'flowName': flowName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      flowName: pulumi.decodeInput(map['flowName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
