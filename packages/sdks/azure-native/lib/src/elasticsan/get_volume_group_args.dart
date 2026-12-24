// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticsan_get_volume_group_args_doc}
/// Arguments for getVolumeGroup.
/// {@endtemplate}
/// {@macro pulumi_elasticsan_get_volume_group_args_doc}
class const GetVolumeGroupArgs({
  /// The name of the ElasticSan.
  required final pulumi.Input<String> elasticSanName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VolumeGroup.
  required final pulumi.Input<String> volumeGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticSanName': elasticSanName,
      'resourceGroupName': resourceGroupName,
      'volumeGroupName': volumeGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticSanName: pulumi.decodeInput(
        map['elasticSanName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumeGroupName: pulumi.decodeInput(
        map['volumeGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
