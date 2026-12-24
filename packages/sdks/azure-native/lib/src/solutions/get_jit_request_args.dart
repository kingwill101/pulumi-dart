// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_solutions_get_jit_request_args_doc}
/// Arguments for getJitRequest.
/// {@endtemplate}
/// {@macro pulumi_solutions_get_jit_request_args_doc}
class const GetJitRequestArgs({
  /// The name of the JIT request.
  required final pulumi.Input<String> jitRequestName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jitRequestName': jitRequestName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jitRequestName: pulumi.decodeInput(
        map['jitRequestName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
