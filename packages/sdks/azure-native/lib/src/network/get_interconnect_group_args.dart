// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_interconnect_group_args_doc}
/// Arguments for getInterconnectGroup.
/// {@endtemplate}
/// {@macro pulumi_network_get_interconnect_group_args_doc}
class const GetInterconnectGroupArgs({
  /// The name of the interconnect group.
  required final pulumi.Input<String> interconnectGroupName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interconnectGroupName': interconnectGroupName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interconnectGroupName: pulumi.decodeInput(
        map['interconnectGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
