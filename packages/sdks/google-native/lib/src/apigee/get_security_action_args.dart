// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_security_action_args_doc}
/// Arguments for getSecurityAction.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_security_action_args_doc}
class const GetSecurityActionArgs({
  required final pulumi.Input<String> environmentId,
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> securityActionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'organizationId': organizationId,
      'securityActionId': securityActionId,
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
      securityActionId: pulumi.decodeInput(
        map['securityActionId'],
        pulumi.decodeString,
      ),
    );
  }
}
