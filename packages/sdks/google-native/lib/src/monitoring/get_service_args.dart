// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitoring_v3_get_service_args_doc}
/// Arguments for getService.
/// {@endtemplate}
/// {@macro pulumi_monitoring_v3_get_service_args_doc}
class const GetServiceArgs({
  required final pulumi.Input<String> serviceId,
  required final pulumi.Input<String> v3Id,
  required final pulumi.Input<String> v3Id1,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceId': serviceId,
      'v3Id': v3Id,
      'v3Id1': v3Id1,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
      v3Id: pulumi.decodeInput(map['v3Id'], pulumi.decodeString),
      v3Id1: pulumi.decodeInput(map['v3Id1'], pulumi.decodeString),
    );
  }
}
