// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicemanagement_v1_get_service_args_doc}
/// Arguments for getService.
/// {@endtemplate}
/// {@macro pulumi_servicemanagement_v1_get_service_args_doc}
class const GetServiceArgs({required final pulumi.Input<String> serviceName}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceName': serviceName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
