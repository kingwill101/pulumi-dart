// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicefabricmesh_get_secret_args_doc}
/// Arguments for getSecret.
/// {@endtemplate}
/// {@macro pulumi_servicefabricmesh_get_secret_args_doc}
class const GetSecretArgs({
  /// Azure resource group name
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the secret resource.
  required final pulumi.Input<String> secretResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'secretResourceName': secretResourceName,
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
    );
  }
}
