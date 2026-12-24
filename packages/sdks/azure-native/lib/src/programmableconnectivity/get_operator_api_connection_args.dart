// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_programmableconnectivity_get_operator_api_connection_args_doc}
/// Arguments for getOperatorApiConnection.
/// {@endtemplate}
/// {@macro pulumi_programmableconnectivity_get_operator_api_connection_args_doc}
class const GetOperatorApiConnectionArgs({
  /// Azure Programmable Connectivity (APC) Operator API Connection Name.
  required final pulumi.Input<String> operatorApiConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operatorApiConnectionName': operatorApiConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operatorApiConnectionName: pulumi.decodeInput(
        map['operatorApiConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
