// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devspaces_list_controller_connection_details_args_doc}
/// Arguments for listControllerConnectionDetails.
/// {@endtemplate}
/// {@macro pulumi_devspaces_list_controller_connection_details_args_doc}
class const ListControllerConnectionDetailsArgs({
  /// Name of the resource.
  required final pulumi.Input<String> name,

  /// Resource group to which the resource belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource ID of the target container host mapped to the Azure Dev Spaces Controller.
  required final pulumi.Input<String> targetContainerHostResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'targetContainerHostResourceId': targetContainerHostResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetContainerHostResourceId: pulumi.decodeInput(
        map['targetContainerHostResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
