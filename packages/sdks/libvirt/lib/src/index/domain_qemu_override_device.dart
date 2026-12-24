// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_qemu_override_device_frontend.dart';

class const DomainQemuOverrideDevice({
  /// Sets the libvirt device alias identifying which frontend device the override applies to.
  required final pulumi.Input<String> alias,

  /// Configures frontend property overrides for the selected QEMU device.
  final pulumi.Input<DomainQemuOverrideDeviceFrontend?>? frontend,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'frontend':
          ?pulumi.Input.mapOptionalInputValue<
            DomainQemuOverrideDeviceFrontend,
            Map<String, dynamic>
          >(frontend, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      frontend: pulumi.decodeOptionalObjectInput(
        map['frontend'],
        DomainQemuOverrideDeviceFrontend.fromMap,
      ),
    );
  }
}
