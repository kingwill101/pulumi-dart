// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connections_get_api_connection_get_api_connection_args_doc}
/// Arguments for getApiConnection.
/// {@endtemplate}
/// {@macro pulumi_connections_get_api_connection_get_api_connection_args_doc}
class const GetApiConnectionArgs({
  /// The name of the API Connection.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the API Connection exists.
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
