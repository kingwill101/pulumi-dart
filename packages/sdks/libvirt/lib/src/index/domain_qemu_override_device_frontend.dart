// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_qemu_override_device_frontend_property.dart';

class const DomainQemuOverrideDeviceFrontend({
  /// Lists individual QEMU frontend properties to override on the selected device.
  final pulumi.Input<List<DomainQemuOverrideDeviceFrontendProperty>?>?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainQemuOverrideDeviceFrontendProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  DomainQemuOverrideDeviceFrontendProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainQemuOverrideDeviceFrontendProperty.fromMap,
        ),
      ),
    );
  }
}
