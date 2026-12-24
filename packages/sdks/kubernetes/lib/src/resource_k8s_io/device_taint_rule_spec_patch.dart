// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_taint_patch.dart';
import 'device_taint_selector_patch.dart';

/// DeviceTaintRuleSpec specifies the selector and one taint.
class const DeviceTaintRuleSpecPatch({
  /// DeviceSelector defines which device(s) the taint is applied to. All selector criteria must be satisfied for a device to match. The empty selector matches all devices. Without a selector, no devices are matches.
  final pulumi.Input<DeviceTaintSelectorPatch?>? deviceSelector,

  /// The taint that gets applied to matching devices.
  final pulumi.Input<DeviceTaintPatch?>? taint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceSelector':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceTaintSelectorPatch,
            Map<String, dynamic>
          >(deviceSelector, (value) => value.toMap()),
      'taint':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceTaintPatch,
            Map<String, dynamic>
          >(taint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceSelector: pulumi.decodeOptionalObjectInput(
        map['deviceSelector'],
        DeviceTaintSelectorPatch.fromMap,
      ),
      taint: pulumi.decodeOptionalObjectInput(
        map['taint'],
        DeviceTaintPatch.fromMap,
      ),
    );
  }
}
