// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicefabricmesh_list_secret_value_args_doc}
/// Arguments for listSecretValue.
/// {@endtemplate}
/// {@macro pulumi_servicefabricmesh_list_secret_value_args_doc}
class const ListSecretValueArgs({
  /// Azure resource group name
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the secret resource.
  required final pulumi.Input<String> secretResourceName,

  /// The name of the secret resource value which is typically the version identifier for the value.
  required final pulumi.Input<String> secretValueResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'secretResourceName': secretResourceName,
      'secretValueResourceName': secretValueResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretResourceName: pulumi.decodeInput(
        map['secretResourceName'],
        pulumi.decodeString,
      ),
      secretValueResourceName: pulumi.decodeInput(
        map['secretValueResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
