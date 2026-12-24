// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerinstance_get_cgprofile_args_doc}
/// Arguments for getCGProfile.
/// {@endtemplate}
/// {@macro pulumi_containerinstance_get_cgprofile_args_doc}
class const GetCGProfileArgs({
  /// ContainerGroupProfile name.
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
