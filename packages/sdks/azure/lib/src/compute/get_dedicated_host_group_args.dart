// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_dedicated_host_group_get_dedicated_host_group_args_doc}
/// Arguments for getDedicatedHostGroup.
/// {@endtemplate}
/// {@macro pulumi_compute_get_dedicated_host_group_get_dedicated_host_group_args_doc}
class const GetDedicatedHostGroupArgs({
  /// Specifies the name of the Dedicated Host Group.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group the Dedicated Host Group is located in.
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
