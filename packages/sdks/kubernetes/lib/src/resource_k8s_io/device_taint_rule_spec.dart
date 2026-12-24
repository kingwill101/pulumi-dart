// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_taint.dart';
import 'device_taint_selector.dart';

/// DeviceTaintRuleSpec specifies the selector and one taint.
class const DeviceTaintRuleSpec({
  /// DeviceSelector defines which device(s) the taint is applied to. All selector criteria must be satisfied for a device to match. The empty selector matches all devices. Without a selector, no devices are matches.
  final pulumi.Input<DeviceTaintSelector?>? deviceSelector,

  /// The taint that gets applied to matching devices.
  required final pulumi.Input<DeviceTaint> taint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceSelector':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceTaintSelector,
            Map<String, dynamic>
          >(deviceSelector, (value) => value.toMap()),
      'taint': pulumi.Input.mapInputValue<DeviceTaint, Map<String, dynamic>>(
        taint,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceSelector: pulumi.decodeOptionalObjectInput(
        map['deviceSelector'],
        DeviceTaintSelector.fromMap,
      ),
      taint: pulumi.decodeObjectInput(map['taint'], DeviceTaint.fromMap),
    );
  }
}
