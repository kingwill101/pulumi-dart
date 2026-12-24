// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'celdevice_selector.dart';

/// DeviceSelector must have exactly one field set.
class const DeviceSelector({
  /// CEL contains a CEL expression for selecting a device.
  final pulumi.Input<CELDeviceSelector?>? cel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cel':
          ?pulumi.Input.mapOptionalInputValue<
            CELDeviceSelector,
            Map<String, dynamic>
          >(cel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cel: pulumi.decodeOptionalObjectInput(
        map['cel'],
        CELDeviceSelector.fromMap,
      ),
    );
  }
}
