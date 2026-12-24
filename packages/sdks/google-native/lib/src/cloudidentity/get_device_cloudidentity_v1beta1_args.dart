// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudidentity_v1beta1_get_device_cloudidentity_v1beta1_args_doc}
/// Arguments for getDevice.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1beta1_get_device_cloudidentity_v1beta1_args_doc}
class const GetDeviceCloudidentityV1beta1Args({
  final pulumi.Input<String?>? customer,
  required final pulumi.Input<String> deviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customer': ?customer, 'deviceId': deviceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customer: pulumi.decodeOptionalInput(
        map['customer'],
        pulumi.decodeString,
      ),
      deviceId: pulumi.decodeInput(map['deviceId'], pulumi.decodeString),
    );
  }
}
