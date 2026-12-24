// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A specification of the desired way to instantiate a disk in the instance template when its created from a source instance.
class const DiskInstantiationConfigResponseComputeBeta({
  /// Specifies whether the disk will be auto-deleted when the instance is deleted (but not when the disk is detached from the instance).
  required final pulumi.Input<bool> autoDelete,

  /// The custom source image to be used to restore this disk when instantiating this instance template.
  required final pulumi.Input<String> customImage,

  /// Specifies the device name of the disk to which the configurations apply to.
  required final pulumi.Input<String> deviceName,

  /// Specifies whether to include the disk and what image to use. Possible values are: - source-image: to use the same image that was used to create the source instance's corresponding disk. Applicable to the boot disk and additional read-write disks. - source-image-family: to use the same image family that was used to create the source instance's corresponding disk. Applicable to the boot disk and additional read-write disks. - custom-image: to use a user-provided image url for disk creation. Applicable to the boot disk and additional read-write disks. - attach-read-only: to attach a read-only disk. Applicable to read-only disks. - do-not-include: to exclude a disk from the template. Applicable to additional read-write disks, local SSDs, and read-only disks.
  required final pulumi.Input<String> instantiateFrom,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDelete': autoDelete,
      'customImage': customImage,
      'deviceName': deviceName,
      'instantiateFrom': instantiateFrom,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDelete: pulumi.decodeInput(map['autoDelete'], pulumi.decodeBool),
      customImage: pulumi.decodeInput(map['customImage'], pulumi.decodeString),
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      instantiateFrom: pulumi.decodeInput(
        map['instantiateFrom'],
        pulumi.decodeString,
      ),
    );
  }
}
