// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesMemBalloonStats({
  /// Specifies the period for gathering statistics from the memory balloon device.
  required final pulumi.Input<double> period,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'period': period};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(period: pulumi.decodeInput(map['period'], pulumi.decodeNumber));
  }
}
