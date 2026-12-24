// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_device_resource_k8s_io_v1beta1.dart';

/// Device represents one individual hardware instance that can be selected based on its attributes. Besides the name, exactly one field must be set.
class const DeviceResourceK8sIoV1beta1({
  /// Basic defines one device instance.
  final pulumi.Input<BasicDeviceResourceK8sIoV1beta1?>? basic,

  /// Name is unique identifier among all devices managed by the driver in the pool. It must be a DNS label.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basic':
          ?pulumi.Input.mapOptionalInputValue<
            BasicDeviceResourceK8sIoV1beta1,
            Map<String, dynamic>
          >(basic, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basic: pulumi.decodeOptionalObjectInput(
        map['basic'],
        BasicDeviceResourceK8sIoV1beta1.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
