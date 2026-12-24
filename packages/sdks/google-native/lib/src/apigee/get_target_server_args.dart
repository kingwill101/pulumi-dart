// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_target_server_args_doc}
/// Arguments for getTargetServer.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_target_server_args_doc}
class const GetTargetServerArgs({
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> targetserverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'organizationId': organizationId,
      'targetserverId': targetserverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      targetserverId: pulumi.decodeInput(
        map['targetserverId'],
        pulumi.decodeString,
      ),
    );
  }
}
