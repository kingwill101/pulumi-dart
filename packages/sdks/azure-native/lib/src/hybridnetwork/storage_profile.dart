// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_disk.dart';
import 'image_reference.dart';
import 'os_disk.dart';

/// Specifies the storage settings for the virtual machine disks.
class const StorageProfile({
  /// Specifies the parameters that are used to add a data disk to a virtual machine.
  final pulumi.Input<List<DataDisk>?>? dataDisks,

  /// The image reference properties.
  final pulumi.Input<ImageReference?>? imageReference,

  /// Specifies information about the operating system disk used by the virtual machine.
  final pulumi.Input<OsDisk?>? osDisk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataDisk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) => pulumi.Input.encodeList<DataDisk, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'imageReference':
          ?pulumi.Input.mapOptionalInputValue<
            ImageReference,
            Map<String, dynamic>
          >(imageReference, (value) => value.toMap()),
      'osDisk':
          ?pulumi.Input.mapOptionalInputValue<OsDisk, Map<String, dynamic>>(
            osDisk,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, DataDisk.fromMap),
      ),
      imageReference: pulumi.decodeOptionalObjectInput(
        map['imageReference'],
        ImageReference.fromMap,
      ),
      osDisk: pulumi.decodeOptionalObjectInput(map['osDisk'], OsDisk.fromMap),
    );
  }
}
