// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_get_enclave_connection_args_doc}
/// Arguments for getEnclaveConnection.
/// {@endtemplate}
/// {@macro pulumi_mission_get_enclave_connection_args_doc}
class const GetEnclaveConnectionArgs({
  /// The name of the Enclave Connection Resource
  required final pulumi.Input<String> enclaveConnectionName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enclaveConnectionName': enclaveConnectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enclaveConnectionName: pulumi.decodeInput(
        map['enclaveConnectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
