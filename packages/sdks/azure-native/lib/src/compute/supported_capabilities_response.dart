// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// List of supported capabilities persisted on the disk resource for VM use.
class const SupportedCapabilitiesResponse({
  /// True if the image from which the OS disk is created supports accelerated networking.
  final pulumi.Input<bool?>? acceleratedNetwork,

  /// CPU architecture supported by an OS disk.
  final pulumi.Input<String?>? architecture,

  /// The disk controllers that an OS disk supports. If set it can be SCSI or SCSI, NVME or NVME, SCSI.
  final pulumi.Input<String?>? diskControllerTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratedNetwork': ?acceleratedNetwork,
      'architecture': ?architecture,
      'diskControllerTypes': ?diskControllerTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratedNetwork: pulumi.decodeOptionalInput(
        map['acceleratedNetwork'],
        pulumi.decodeBool,
      ),
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      diskControllerTypes: pulumi.decodeOptionalInput(
        map['diskControllerTypes'],
        pulumi.decodeString,
      ),
    );
  }
}
