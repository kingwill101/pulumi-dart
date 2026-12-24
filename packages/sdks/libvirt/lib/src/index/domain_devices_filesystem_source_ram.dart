// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesFilesystemSourceRam({
  /// Defines the units for the RAM source of the filesystem.
  final pulumi.Input<String?>? units,

  /// Specifies the usage type for the RAM source of the filesystem.
  required final pulumi.Input<double> usage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'units': ?units, 'usage': usage};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      units: pulumi.decodeOptionalInput(map['units'], pulumi.decodeString),
      usage: pulumi.decodeInput(map['usage'], pulumi.decodeNumber),
    );
  }
}
