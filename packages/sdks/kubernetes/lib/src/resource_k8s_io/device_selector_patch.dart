// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'celdevice_selector_patch.dart';

/// DeviceSelector must have exactly one field set.
class const DeviceSelectorPatch({
  /// CEL contains a CEL expression for selecting a device.
  final pulumi.Input<CELDeviceSelectorPatch?>? cel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cel':
          ?pulumi.Input.mapOptionalInputValue<
            CELDeviceSelectorPatch,
            Map<String, dynamic>
          >(cel, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cel: pulumi.decodeOptionalObjectInput(
        map['cel'],
        CELDeviceSelectorPatch.fromMap,
      ),
    );
  }
}
