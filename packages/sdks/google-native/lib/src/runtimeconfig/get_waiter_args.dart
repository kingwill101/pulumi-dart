// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_runtimeconfig_v1beta1_get_waiter_args_doc}
/// Arguments for getWaiter.
/// {@endtemplate}
/// {@macro pulumi_runtimeconfig_v1beta1_get_waiter_args_doc}
class const GetWaiterArgs({
  required final pulumi.Input<String> configId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> waiterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configId': configId,
      'project': ?project,
      'waiterId': waiterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeInput(map['configId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      waiterId: pulumi.decodeInput(map['waiterId'], pulumi.decodeString),
    );
  }
}
