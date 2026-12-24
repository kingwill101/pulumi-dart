// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_device_patch.dart';

/// Device represents one individual hardware instance that can be selected based on its attributes. Besides the name, exactly one field must be set.
class const DevicePatchResourceK8sIoV1alpha3({
  /// Basic defines one device instance.
  final pulumi.Input<BasicDevicePatch?>? basic,

  /// Name is unique identifier among all devices managed by the driver in the pool. It must be a DNS label.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basic':
          ?pulumi.Input.mapOptionalInputValue<
            BasicDevicePatch,
            Map<String, dynamic>
          >(basic, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basic: pulumi.decodeOptionalObjectInput(
        map['basic'],
        BasicDevicePatch.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
