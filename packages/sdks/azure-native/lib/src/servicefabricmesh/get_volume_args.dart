// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicefabricmesh_get_volume_args_doc}
/// Arguments for getVolume.
/// {@endtemplate}
/// {@macro pulumi_servicefabricmesh_get_volume_args_doc}
class const GetVolumeArgs({
  /// Azure resource group name
  required final pulumi.Input<String> resourceGroupName,

  /// The identity of the volume.
  required final pulumi.Input<String> volumeResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'volumeResourceName': volumeResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumeResourceName: pulumi.decodeInput(
        map['volumeResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
