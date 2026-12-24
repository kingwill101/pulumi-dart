// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerDeviceReadIop({
  /// The device path on the host, e.g. `/dev/sda`.
  required final pulumi.Input<String> path,

  /// The read IOPS limit.
  required final pulumi.Input<int> rate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'rate': rate};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      rate: pulumi.decodeInput(map['rate'], pulumi.decodeInt),
    );
  }
}
