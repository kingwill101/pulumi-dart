// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_dedicated_host_get_dedicated_host_args_doc}
/// Arguments for getDedicatedHost.
/// {@endtemplate}
/// {@macro pulumi_compute_get_dedicated_host_get_dedicated_host_args_doc}
class const GetDedicatedHostArgs({
  /// Specifies the name of the Dedicated Host Group the Dedicated Host is located in.
  required final pulumi.Input<String> dedicatedHostGroupName,

  /// Specifies the name of the Dedicated Host.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group the Dedicated Host is located in.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedHostGroupName': dedicatedHostGroupName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedHostGroupName: pulumi.decodeInput(
        map['dedicatedHostGroupName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
