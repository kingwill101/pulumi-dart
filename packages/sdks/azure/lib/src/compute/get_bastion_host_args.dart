// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_bastion_host_get_bastion_host_args_doc}
/// Arguments for getBastionHost.
/// {@endtemplate}
/// {@macro pulumi_compute_get_bastion_host_get_bastion_host_args_doc}
class const GetBastionHostArgs({
  /// The name of the Bastion Host.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Bastion Host exists.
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
