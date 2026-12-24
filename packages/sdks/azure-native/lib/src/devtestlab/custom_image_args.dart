// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_image_properties_custom.dart';
import 'custom_image_properties_from_plan.dart';
import 'custom_image_properties_from_vm.dart';
import 'data_disk_storage_type_info.dart';

/// {@template pulumi_devtestlab_custom_image_args_doc}
/// The set of arguments for CustomImage.
/// {@endtemplate}
/// {@macro pulumi_devtestlab_custom_image_args_doc}
class const CustomImageArgs({
  /// The author of the custom image.
  final pulumi.Input<String?>? author,

  /// Storage information about the plan related to this custom image
  final pulumi.Input<CustomImagePropertiesFromPlan?>? customImagePlan,

  /// Storage information about the data disks present in the custom image
  final pulumi.Input<List<DataDiskStorageTypeInfo>?>? dataDiskStorageInfo,

  /// The description of the custom image.
  final pulumi.Input<String?>? description,

  /// Whether or not the custom images underlying offer/plan has been enabled for programmatic deployment
  final pulumi.Input<bool?>? isPlanAuthorized,

  /// The name of the lab.
  required final pulumi.Input<String> labName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The Managed Image Id backing the custom image.
  final pulumi.Input<String?>? managedImageId,

  /// The Managed Snapshot Id backing the custom image.
  final pulumi.Input<String?>? managedSnapshotId,

  /// The name of the CustomImage
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The VHD from which the image is to be created.
  final pulumi.Input<CustomImagePropertiesCustom?>? vhd,

  /// The virtual machine from which the image is to be created.
  final pulumi.Input<CustomImagePropertiesFromVm?>? vm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author,
      'customImagePlan':
          ?pulumi.Input.mapOptionalInputValue<
            CustomImagePropertiesFromPlan,
            Map<String, dynamic>
          >(customImagePlan, (value) => value.toMap()),
      'dataDiskStorageInfo':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataDiskStorageTypeInfo>,
            List<Map<String, dynamic>>
          >(
            dataDiskStorageInfo,
            (value) =>
                pulumi.Input.encodeList<
                  DataDiskStorageTypeInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'isPlanAuthorized': ?isPlanAuthorized,
      'labName': labName,
      'location': ?location,
      'managedImageId': ?managedImageId,
      'managedSnapshotId': ?managedSnapshotId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vhd':
          ?pulumi.Input.mapOptionalInputValue<
            CustomImagePropertiesCustom,
            Map<String, dynamic>
          >(vhd, (value) => value.toMap()),
      'vm':
          ?pulumi.Input.mapOptionalInputValue<
            CustomImagePropertiesFromVm,
            Map<String, dynamic>
          >(vm, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptionalInput(map['author'], pulumi.decodeString),
      customImagePlan: pulumi.decodeOptionalObjectInput(
        map['customImagePlan'],
        CustomImagePropertiesFromPlan.fromMap,
      ),
      dataDiskStorageInfo: pulumi.decodeOptionalInput(
        map['dataDiskStorageInfo'],
        (value) =>
            pulumi.decodeObjectList(value, DataDiskStorageTypeInfo.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isPlanAuthorized: pulumi.decodeOptionalInput(
        map['isPlanAuthorized'],
        pulumi.decodeBool,
      ),
      labName: pulumi.decodeInput(map['labName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedImageId: pulumi.decodeOptionalInput(
        map['managedImageId'],
        pulumi.decodeString,
      ),
      managedSnapshotId: pulumi.decodeOptionalInput(
        map['managedSnapshotId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vhd: pulumi.decodeOptionalObjectInput(
        map['vhd'],
        CustomImagePropertiesCustom.fromMap,
      ),
      vm: pulumi.decodeOptionalObjectInput(
        map['vm'],
        CustomImagePropertiesFromVm.fromMap,
      ),
    );
  }
}
