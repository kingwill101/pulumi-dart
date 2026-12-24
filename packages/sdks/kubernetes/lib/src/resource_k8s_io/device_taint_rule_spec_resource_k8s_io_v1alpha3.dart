// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_taint_resource_k8s_io_v1alpha3.dart';
import 'device_taint_selector_resource_k8s_io_v1alpha3.dart';

/// DeviceTaintRuleSpec specifies the selector and one taint.
class const DeviceTaintRuleSpecResourceK8sIoV1alpha3({
  /// DeviceSelector defines which device(s) the taint is applied to. All selector criteria must be satisfied for a device to match. The empty selector matches all devices. Without a selector, no devices are matches.
  final pulumi.Input<DeviceTaintSelectorResourceK8sIoV1alpha3?>? deviceSelector,

  /// The taint that gets applied to matching devices.
  required final pulumi.Input<DeviceTaintResourceK8sIoV1alpha3> taint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceSelector':
          ?pulumi.Input.mapOptionalInputValue<
            DeviceTaintSelectorResourceK8sIoV1alpha3,
            Map<String, dynamic>
          >(deviceSelector, (value) => value.toMap()),
      'taint':
          pulumi.Input.mapInputValue<
            DeviceTaintResourceK8sIoV1alpha3,
            Map<String, dynamic>
          >(taint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceSelector: pulumi.decodeOptionalObjectInput(
        map['deviceSelector'],
        DeviceTaintSelectorResourceK8sIoV1alpha3.fromMap,
      ),
      taint: pulumi.decodeObjectInput(
        map['taint'],
        DeviceTaintResourceK8sIoV1alpha3.fromMap,
      ),
    );
  }
}
