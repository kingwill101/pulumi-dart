// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BuildxBuilderKubernetesQemu({
  /// Sets the QEMU emulation image.
  final pulumi.Input<String?>? image,

  /// Install QEMU emulation for multi-platform support.
  final pulumi.Input<bool?>? install,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'image': ?image, 'install': ?install};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      install: pulumi.decodeOptionalInput(map['install'], pulumi.decodeBool),
    );
  }
}
