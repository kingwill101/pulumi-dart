// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_sharedflow_args_doc}
/// Arguments for getSharedflow.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_sharedflow_args_doc}
class const GetSharedflowArgs({
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> sharedflowId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': organizationId,
      'sharedflowId': sharedflowId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      sharedflowId: pulumi.decodeInput(
        map['sharedflowId'],
        pulumi.decodeString,
      ),
    );
  }
}
