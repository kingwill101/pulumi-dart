// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_group_meta_data.dart';
import 'volume_group_volume_properties.dart';

/// {@template pulumi_netapp_volume_group_args_doc}
/// The set of arguments for VolumeGroup.
/// {@endtemplate}
/// {@macro pulumi_netapp_volume_group_args_doc}
class const VolumeGroupArgs({
  /// The name of the NetApp account
  required final pulumi.Input<String> accountName,

  /// Volume group details
  final pulumi.Input<VolumeGroupMetaData?>? groupMetaData,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the volumeGroup
  final pulumi.Input<String?>? volumeGroupName,

  /// List of volumes from group
  final pulumi.Input<List<VolumeGroupVolumeProperties>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'groupMetaData':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeGroupMetaData,
            Map<String, dynamic>
          >(groupMetaData, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'volumeGroupName': ?volumeGroupName,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeGroupVolumeProperties>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeGroupVolumeProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      groupMetaData: pulumi.decodeOptionalObjectInput(
        map['groupMetaData'],
        VolumeGroupMetaData.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      volumeGroupName: pulumi.decodeOptionalInput(
        map['volumeGroupName'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeGroupVolumeProperties.fromMap),
      ),
    );
  }
}
