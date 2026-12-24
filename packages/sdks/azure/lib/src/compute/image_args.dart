// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_data_disk.dart';
import 'image_os_disk.dart';

/// {@template pulumi_compute_image_image_args_doc}
/// The set of arguments for Image.
/// {@endtemplate}
/// {@macro pulumi_compute_image_image_args_doc}
class const ImageArgs({
  /// One or more `dataDisk` blocks as defined below.
  ///
  /// &gt; **Note:** `dataDisk` cannot be set together with `sourceVirtualMachineId`.
  final pulumi.Input<List<ImageDataDisk>?>? dataDisks,

  /// The Hyper-V Generation Type of the Virtual Machine created from the image as `V1`, `V2`. Defaults to `V1`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hyperVGeneration,

  /// Specified the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `osDisk` blocks as defined below. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `osDisk` cannot be set together with `sourceVirtualMachineId`.
  final pulumi.Input<ImageOsDisk?>? osDisk,

  /// The name of the resource group in which to create the image. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The Virtual Machine ID from which to create the image.
  final pulumi.Input<String?>? sourceVirtualMachineId,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Is zone resiliency enabled? Defaults to `false`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `zoneResilient` can only be set to `true` if the image is stored in a region that supports availability zones.
  ///
  /// &gt; **Note:** `zoneResilient` cannot be set together with `sourceVirtualMachineId`.
  final pulumi.Input<bool?>? zoneResilient,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageDataDisk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<ImageDataDisk, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'hyperVGeneration': ?hyperVGeneration,
      'location': ?location,
      'name': ?name,
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ImageOsDisk,
            Map<String, dynamic>
          >(osDisk, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sourceVirtualMachineId': ?sourceVirtualMachineId,
      'tags': ?tags,
      'zoneResilient': ?zoneResilient,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, ImageDataDisk.fromMap),
      ),
      hyperVGeneration: pulumi.decodeOptionalInput(
        map['hyperVGeneration'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osDisk: pulumi.decodeOptionalObjectInput(
        map['osDisk'],
        ImageOsDisk.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceVirtualMachineId: pulumi.decodeOptionalInput(
        map['sourceVirtualMachineId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zoneResilient: pulumi.decodeOptionalInput(
        map['zoneResilient'],
        pulumi.decodeBool,
      ),
    );
  }
}
