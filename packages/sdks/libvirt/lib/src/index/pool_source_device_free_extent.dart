// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolSourceDeviceFreeExtent({
  /// Indicates the end value for the free extents available in the source device.
  required final pulumi.Input<double> end,

  /// Defines the starting point for the free extents in the source device.
  required final pulumi.Input<double> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'end': end, 'start': start};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      end: pulumi.decodeInput(map['end'], pulumi.decodeNumber),
      start: pulumi.decodeInput(map['start'], pulumi.decodeNumber),
    );
  }
}
