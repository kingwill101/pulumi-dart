// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerinstance_get_container_group_profile_args_doc}
/// Arguments for getContainerGroupProfile.
/// {@endtemplate}
/// {@macro pulumi_containerinstance_get_container_group_profile_args_doc}
class const GetContainerGroupProfileArgs({
  /// The name of the container group profile.
  required final pulumi.Input<String> containerGroupProfileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerGroupProfileName': containerGroupProfileName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerGroupProfileName: pulumi.decodeInput(
        map['containerGroupProfileName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
