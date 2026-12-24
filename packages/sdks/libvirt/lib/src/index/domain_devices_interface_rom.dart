// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceRom({
  /// Configures the BAR settings for the ROM attribute of the host device.
  final pulumi.Input<String?>? bar,

  /// Sets whether the ROM of the host device is enabled or disabled.
  final pulumi.Input<String?>? enabled,

  /// Specifies the path to the ROM file used by the host device for initialization.
  final pulumi.Input<String?>? file,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bar': ?bar, 'enabled': ?enabled, 'file': ?file};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bar: pulumi.decodeOptionalInput(map['bar'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeString),
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
    );
  }
}
