// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerPortRange({
  /// The last port in the range. Must be from 1 through 65535 and greater than `start`.
  required final pulumi.Input<double> end,

  /// The first port in the range. Must be from 1 through 65535 and less than `end`.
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
