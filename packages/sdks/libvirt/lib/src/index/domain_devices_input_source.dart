// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_input_source_ev_dev.dart';
import 'domain_devices_input_source_passthrough.dart';

class const DomainDevicesInputSource({
  /// Configures an event device as the source for the input device.
  final pulumi.Input<DomainDevicesInputSourceEvDev?>? evDev,

  /// Enables passthrough mode for the input device source configuration.
  final pulumi.Input<DomainDevicesInputSourcePassthrough?>? passthrough,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evDev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInputSourceEvDev,
            Map<String, dynamic>
          >(evDev, (value) => value.toMap()),
      'passthrough':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInputSourcePassthrough,
            Map<String, dynamic>
          >(passthrough, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evDev: pulumi.decodeOptionalObjectInput(
        map['evDev'],
        DomainDevicesInputSourceEvDev.fromMap,
      ),
      passthrough: pulumi.decodeOptionalObjectInput(
        map['passthrough'],
        DomainDevicesInputSourcePassthrough.fromMap,
      ),
    );
  }
}
