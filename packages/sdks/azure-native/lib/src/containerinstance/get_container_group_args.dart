// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerinstance_get_container_group_args_doc}
/// Arguments for getContainerGroup.
/// {@endtemplate}
/// {@macro pulumi_containerinstance_get_container_group_args_doc}
class const GetContainerGroupArgs({
  /// The name of the container group.
  required final pulumi.Input<String> containerGroupName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerGroupName': containerGroupName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerGroupName: pulumi.decodeInput(
        map['containerGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
