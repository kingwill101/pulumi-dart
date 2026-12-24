// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReservationSpecificReservationInstancePropertyLocalSsd({
  /// The size of the disk in base-2 GB.
  required final pulumi.Input<int> diskSizeGb,

  /// The disk interface to use for attaching this disk. Default value: "SCSI" Possible values: ["SCSI", "NVME"]
  required final pulumi.Input<String> interface,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskSizeGb': diskSizeGb, 'interface': interface};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      interface: pulumi.decodeInput(map['interface'], pulumi.decodeString),
    );
  }
}
