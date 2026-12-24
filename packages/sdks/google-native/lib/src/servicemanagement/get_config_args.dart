// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicemanagement_v1_get_config_args_doc}
/// Arguments for getConfig.
/// {@endtemplate}
/// {@macro pulumi_servicemanagement_v1_get_config_args_doc}
class const GetConfigArgs({
  required final pulumi.Input<String> configId,
  required final pulumi.Input<String> serviceName,
  final pulumi.Input<String?>? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configId': configId,
      'serviceName': serviceName,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeInput(map['configId'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
    );
  }
}
