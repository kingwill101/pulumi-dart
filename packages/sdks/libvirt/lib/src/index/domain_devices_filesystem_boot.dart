// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemBoot({
  /// Sets the load parameter for the booting process of the redirected device, influencing how it is activated.
  final pulumi.Input<String?>? loadParm,

  /// Specifies the boot order for the redirected device, controlling the sequence of device initialization.
  required final pulumi.Input<double> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'loadParm': ?loadParm, 'order': order};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loadParm: pulumi.decodeOptionalInput(
        map['loadParm'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeInput(map['order'], pulumi.decodeNumber),
    );
  }
}
